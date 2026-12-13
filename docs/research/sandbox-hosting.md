# Sandbox hosting options

This file compares ways to give learners the Forgejo [sandbox](../../sandbox/)
without a local Docker setup. The meeting on 2026-12-08 asked for this
comparison. See [2026-12-08.md](../meetings/2026-12-08.md).

The research date is 2026-12-12. Prices and free quotas change often. Check the
sources before you decide. We tested a Codespaces prototype on 2026-12-12 and
2026-12-13. See [section 2](#2-github-codespaces).

## What the sandbox needs

The sandbox is [compose.yaml](../../sandbox/compose.yaml): Forgejo, a Forgejo
runner, a privileged Docker-in-Docker (`dind`) service for CI jobs, and the game
master. These needs decide which hosts can work:

- **Privileged containers.** CI (G1 in
  [sandbox-requirements.md](../tech/sandbox-requirements.md)) uses `dind`. A
  host without privileged containers needs the runner `host` label, or no CI.
- **A process that runs for the whole session.** The game master receives
  webhooks and schedules events (X1).
- **A browser URL for Forgejo.** `FORGEJO__server__ROOT_URL` must match the URL
  that the learner opens.
- **Reset and start states** (X3, X4).

## Summary

| Option | Learner needs | Cost for us | Cost for learner | Session limit | CI with `dind` | Our effort |
| :-- | :-- | :-- | :-- | :-- | :-- | :-- |
| 1. AWS launcher (exists) | Browser, access code | ≈0.09 USD/h per learner | None | We set it (180 min) | Yes | Done; must run and pay |
| 2. GitHub Codespaces | GitHub account | None | Free quota: 60 h/month on 2 cores | Quota only | Yes (tested) | Low; prototype done |
| 3. Shared server, one Forgejo | Browser, account | One server | None | None | Yes | High: multi-tenant game master |
| 4. Shared server, one stack per learner | Browser | One large server | None | We set it | Yes | Medium |
| 5. CSC Rahti / cPouta | Browser | Free for Finnish academia | None | We set it | Rahti: no. cPouta: yes | Medium |
| 6. Google Cloud Shell | Google account | None | Free, 50 h/week | 12 h per session | Not tested | Low |
| 7. Browser lab platforms | Platform account | None to high | Free tiers: 1–2 h | 1–2 h free | Varies | Medium |
| 8. Local install | Docker Desktop, admin rights | None | None | None | Yes | Medium; support per learner |

## 1. AWS launcher (current solution)

The project already has this. See [cloud/README.md](../../cloud/README.md). Each
learner gets one EC2 instance from a web page.

**Pros**

- It works today. The tests run without AWS.
- The learner needs only a browser and an access code. No account is necessary.
- Each learner has an isolated machine. Root access in CI cannot harm other
  learners.
- The project controls the lifetime, the size, and the number of sandboxes.
- Cost is low per session: about 0.09 USD per hour, or 0.27 USD for 3 hours.

**Cons**

- Someone must own an AWS account, pay the bill, and run `terraform apply`.
- A sandbox takes 3–5 minutes to start.
- All work is lost after the lifetime. Paths that build on earlier paths (X4)
  need a new start state each time.
- No HTTPS yet. Forgejo is on plain HTTP, port 3000.
- Self-paced learners outside a workshop need a public launcher. Then the access
  code and `max_sessions` limit the cost, but also limit the learners.

## 2. GitHub Codespaces

The learner selects **Code → Codespaces → Create**. Forgejo opens on a forwarded
port. The prototype has 3 files:

- [devcontainer.json](../../.devcontainer/devcontainer.json) defines the
  codespace.
- [start.sh](../../.devcontainer/start.sh) starts the compose stack at each
  start of the codespace. It writes the logins to `learner/LOGIN.md`.
- [learner/README.md](../../learner/README.md) is the guide for the learner.
  The codespace opens it at the first start.

**Test result**

We tested the prototype on 2026-12-12 and 2026-12-13:

- CI with the privileged `dind` service passed.
- Forgejo was ready less than 5 minutes after **Create**. The test used no
  prebuild.
- The learner steps worked for both logins. `contributor` has write access and
  clones the repository. `newcomer` has read access and forks the repository
  first. Both logged in, cloned, pushed a branch, and opened a pull request.

**What the prototype needed**

- The docker-in-docker feature with `"moby": false`. The moby packages do not
  exist for Debian trixie, the base of the image.
- Docker in Docker, not Docker outside of Docker. The bind mounts in
  [compose.yaml](../../sandbox/compose.yaml) need a daemon that sees the
  workspace files.
- `ROOT_URL` is the forwarded URL, so the links in Forgejo open in the browser.
  The port is private, so git cannot use this URL. Two settings send git to
  `localhost:3000` instead:
  - `start.sh` adds a `url.insteadOf` rule to the git config of the terminal.
  - [setup.py](../../sandbox/setup.py) gives the runner the same rule as
    environment variables, so CI jobs can clone.

**Pros**

- No infrastructure for us. Codespaces from a public repository are billed to
  the learner's personal account.
- Free quota: 120 core hours and 15 GB per month on GitHub Free. That is 60
  hours on a 2-core machine. Verified students get 180 core hours.
- The learner needs a GitHub account. Most learning paths need one anyway (for
  example "New to GitHub").
- The learner gets a terminal and VS Code in the browser. Git exercises (G2, G5)
  use the same terminal.
- The codespace keeps its disk when it stops. The learner can continue a path
  later (X4).
- The meeting on 2026-12-08 already preferred this option.

**Cons**

- The forwarded URL is known only at start:
  `https://${CODESPACE_NAME}-3000.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}`.
  `start.sh` sets `FORGEJO_ROOT_URL` from these variables.
- After each restart of the codespace, the learner must run
  `code -r tinystats` again.
- The guide opens by itself only in the VS Code web client.
- Forwarded ports are private by default. Only the learner can open them. This
  is good for security, but a mentor cannot look at the sandbox.
- The learner sees two forges at the same time: GitHub and Forgejo. This can
  confuse a beginner.
- The free quota is per learner. A learner who uses Codespaces for other work
  can run out.
- Organizations get no free quota. GitHub Classroom, with its teacher allowance,
  closed on 2026-08-28.
- Each codespace downloads the images at start. Prebuilds make the start faster,
  but prebuild storage costs the repository owner.

## 3. Shared server with one Forgejo for all learners

One VM (university, Hetzner, cPouta) runs one Forgejo. Each learner gets an
account and a copy of the seeded repositories.

**Pros**

- One server for all learners. A Hetzner CX23 (2 vCPU, 4 GB) costs about 6 EUR
  per month. A workshop needs a larger server.
- Fast start for the learner. No container starts per learner.
- Mentors can see the work of all learners.
- Work persists between sessions (X4).

**Cons**

- The game master, the actors, and the seed script assume one learner. They must
  handle many learners.
- Reset of one learner (X3) is harder. Other learners use the same instance.
- Admin and maintain paths (F5, F8, F9) give the learner power over the instance
  or the organization. Each learner needs a separate organization.
- CI jobs of all learners share one runner. A workshop can make a long queue.
- Someone must run the server, the backups, and the updates.

## 4. Shared server with one stack per learner

One large server runs one copy of [compose.yaml](../../sandbox/compose.yaml) per
learner. A tool such as [Coder](https://coder.com) (open source, AGPL-3.0, free
Community Edition) or a small launcher starts the stacks. A reverse proxy gives
each learner a URL.

**Pros**

- The sandbox code stays single-learner. No change to the game master.
- One server bill instead of one VM per learner.
- Fast start after the first image download. All stacks share the image cache.
- Coder adds accounts, a web terminal, and lifetime limits.

**Cons**

- Privileged `dind` containers of all learners run on one host. A learner can
  get root on the shared host. Use only with trusted learners, or use a VM per
  learner.
- Someone must run the server, the proxy, and Coder.
- The server size is not measured. Measure the memory of one stack before you
  choose.

## 5. CSC Rahti or cPouta

CSC gives free cloud resources to Finnish universities and research. Teachers
can make a course project for students.

**Pros**

- Free for the project at a Finnish university.
- Data stays in Finland.
- cPouta gives VMs. Options 1, 3 and 4 can run there.

**Cons**

- Rahti (Kubernetes/OKD) does not allow root or privileged containers. `dind`
  cannot run there. CI needs the runner `host` label, without isolation.
- Only for Finnish academic use. Learners outside Finland cannot use it in a
  public course.
- Quotas need an application.

## 6. Google Cloud Shell

Cloud Shell is a free Linux shell in the browser with Docker. The learner opens
Forgejo with **Web Preview**.

**Pros**

- Free. No credit card needed.
- Docker is installed.
- 5 GB home folder persists between sessions.

**Cons**

- The learner needs a Google account.
- 50 hours per week, 12 hours per session. Sessions without input end after 40
  minutes. The game master stops then.
- Cloud Shell is itself a container. Privileged `dind` is not tested.
- Web Preview gives one URL per port. Forgejo `ROOT_URL` must match it.
- An "Open in Cloud Shell" link clones a repository. The learner must then run
  the setup.

## 7. Browser lab platforms

| Platform | Free tier | Paid | Note |
| :-- | :-- | :-- | :-- |
| [Killercoda](https://killercoda.com) | 1 h per scenario, 1 at a time | About 10 USD/month for 4 h | Ubuntu with Docker. Creators write scenarios in Markdown. |
| [iximiuz Labs](https://labs.iximiuz.com) | 1 h per day, 1 playground | From 3.60 USD/month; trainers 6 USD per seat | Custom playgrounds. Free accounts own 1. |
| [Play with Docker](https://labs.play-with-docker.com) | 2 h per session | None | Needs a Docker Hub account. Nothing persists. |
| [Instruqt](https://instruqt.com) | Trial only | Quote; median contract about 28,000 USD/year | Built for courses. LMS integration. |

**Pros**

- No infrastructure for us.
- Killercoda and Instruqt show the instructions beside the terminal.

**Cons**

- Free sessions (1–2 h) are too short for many paths. Paths with delays (X1)
  need more time.
- The sandbox starts from zero in each session. Seed time counts against the
  limit.
- The learner needs an account on one more platform.
- Instruqt is too expensive for this project.

## 8. Local install

The learner runs the sandbox on their own computer. Today this needs Docker and
the command line. See [sandbox/README.md](../../sandbox/README.md). We can make
it easier for the learner in three ways:

| Variant | What the learner does | Command line |
| :-- | :-- | :-- |
| a. Launcher command | Installs Docker Desktop. Runs one command, for example `uvx ioss-sandbox start`. The command starts the stack and opens the browser. | One command |
| b. VS Code dev container | Installs Docker Desktop, VS Code, and the Dev Containers extension. Selects **Reopen in Container**. Uses the same `devcontainer.json` as option 2. | None |
| c. Docker Desktop extension | Installs Docker Desktop. Installs our extension from the marketplace. Selects **Start sandbox**. | None |

For all variants, publish prebuilt images. Then the learner does not clone this
repository.

**Pros**

- No cost for us or for the learner.
- No session limit. Work persists between sessions (X4).
- No account on another platform.
- Works offline after the first image download.
- Each learner has an isolated sandbox. Root access in CI harms only the
  learner's own Docker.
- Variant b shares its configuration with Codespaces.

**Cons**

- The learner must install Docker Desktop. This is the hardest step for a
  beginner:
  - On Windows, Docker Desktop needs WSL2, admin rights, and a restart. Some
    computers need virtualization switched on in the BIOS.
  - Managed university or company laptops often block the install.
  - The stack needs several GB of disk and RAM. The exact amount is not
    measured.
- Each failed install needs a helper. Support time grows with the number of
  learners.
- Docker Desktop is free for personal use, education, and small companies.
  Larger companies must pay for it.
- Variant c is not tested. A Docker Desktop extension runs a compose file, but
  the privileged `dind` service may not work there.
- [Podman Desktop](https://podman-desktop.io) is a free alternative. Privileged
  `dind` on Podman is not tested.
- A Docker-free install is not practical. Forgejo has no native Windows support
  since 2024.

**Use** for learners with experience of installing software. For beginners,
prefer a cloud option.

## Ruled out

- **Gitpod / Ona.** Gitpod Classic closed in October 2025. Ona Cloud closed on
  2026-10-31.
- **GitHub Classroom.** Closed on 2026-08-28.

## Recommendation

1. Use Codespaces for self-paced learners. The prototype works: `dind` CI, the
   `ROOT_URL`, and the start time passed the test. It is free for us and for
   most learners.
2. Keep the AWS launcher for workshops. It needs no learner account and has a
   predictable cost.
3. If the project gets a host institution, test option 4 on cPouta or a
   university VM.

## Open questions

- How much memory and disk does one stack use? This decides the server size for
  options 3 and 4.
- Do we want CI to run in containers, or is the runner `host` label enough for
  the exercises?
- Is a GitHub account acceptable for all learners? Some paths teach how to
  create one.

## Sources

- [GitHub
  plans](https://docs.github.com/get-started/learning-about-github/githubs-products):
  Codespaces quota
- [Forwarding ports in your
  codespace](https://docs.github.com/en/codespaces/developing-in-a-codespace/forwarding-ports-in-your-codespace)
- [Codespaces port forwarding
  domain](https://github.blog/changelog/2023-07-14-codespaces-port-forwarding-domain-name-updates/)
- [GitHub Classroom sign-ups
  closed](https://github.blog/changelog/2026-05-26-github-classroom-sign-ups-are-no-longer-available/)
- [GitHub Classroom
  deprecated](https://traceary.com/github/2026-08-27-github-classroom-deprecated)
- [Gitpod Classic sunset](https://ona.com/stories/gitpod-classic-payg-sunset)
- [Ona free tier retired](https://agentdeals.dev/vendor/ona)
- [Cloud Shell quotas and
  limits](https://docs.cloud.google.com/shell/docs/quotas-limits)
- [Killercoda creator docs](https://killercoda.com/creators)
- [iximiuz Labs pricing](https://labs.iximiuz.com/pricing)
- [Play with Docker](https://github.com/play-with-docker/play-with-docker)
- [Play with Docker tutorial (2 h
  sessions)](https://www.datacamp.com/tutorial/play-with-docker)
- [Instruqt
  pricing](https://www.howdygo.com/blog/virtual-training-labs-software)
- [Coder](https://coder.com/solutions/workspaces)
- [Rahti](https://rahti.csc.fi/)
- [CSC free-of-charge use](https://research.csc.fi/free-of-charge-use/)
- [Hetzner cloud prices](https://cloudtally.eu/hetzner-cloud-prices)
- [Forgejo runner
  configuration](https://forgejo.org/docs/latest/admin/actions/configuration/):
  `host` label
- [Docker Desktop
  license](https://docs.docker.com/subscription/desktop-license/)
- [Docker extension
  architecture](https://docs.docker.com/extensions/extensions-sdk/architecture/):
  compose backend
- [Podman Desktop](https://podman-desktop.io)
- [Forgejo](https://en.wikipedia.org/wiki/Forgejo): platform support
