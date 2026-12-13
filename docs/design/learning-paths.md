# Learning paths

A learning path is an ordered sequence of learning activities. It moves a
learner from a start competence to a goal competence. Prerequisites set the
order. A checkpoint shows that the learner reached the goal ([Learning Path
Specification](https://www.academia.edu/22122142/Learning_Path_Specification);
[Wikipedia: Learning pathway](https://en.wikipedia.org/wiki/Learning_pathway)).

The numbers in this file are task numbers:

- `C12` is task 12 in [contributor.md](../content/contributor.md).
- `M12` is task 12 in [maintainer.md](../content/maintainer.md).

The tables are the only source of the task text.

Each path has the same fields:

- **Goal:** the competence at the end.
- **Start:** the prerequisites. They apply only in single-player mode. See
  [Order of the paths](#order-of-the-paths).
- **Stages:** the tasks, in order. A stage needs the stage before it.
- **Checkpoint:** the exercise in the sandbox that shows the goal.
- **Sandbox needs:** the features that the game must have for this path. See
  [sandbox-requirements.md](../tech/sandbox-requirements.md).

## Outside the sandbox

The sandbox has no chat, mailing list, forum, or private report channel. The
paths do not use these tasks: C46, C50, C53, C75, C87, M27, M49. The task tables
keep them.

The sandbox has no security lead role. The paths do not use the security tasks
M91–M97. Task M90 stays in the New project path.

For community building, read these references in
[references.md](../content/references.md):

- 7: Fogel, *Producing open source software*, [Chapter 6
  "Communications"](https://producingoss.com/en/communications.html). It covers
  forums, written culture, and difficult people.
- 36: Open Source Guides, *Building welcoming communities*.
- 37: CHAOSS, *Practitioner guides* for community health.

## Order of the paths

The order depends on the game mode.

In single-player mode, the paths form a ladder. The player starts as a
contributor. After the contributor paths, the player can continue as a promoted
contributor on the maintainer paths.

```mermaid
flowchart LR
  A["Part A<br/>Contributor paths"] --> B["Promoted contributor<br/>(start situation in part B)"] --> C["Part B<br/>Maintainer paths"]
```

In multiplayer mode, the paths have no fixed order. Each player has 1 role in a
round, for example in [multiplayer-quests.md](multiplayer-quests.md). The
players can switch roles in the next round. A player can then play a maintainer
role before a contributor role.

In multiplayer mode, the **Start** fields do not apply. The quest issue of a
role gives the player the permissions and the steps for that role. For example,
a new player can take the Reviewer role in round 1.

## Part A · Contributors

### Overview

A player does 3 steps:

1. Choose a project. Do the setup. Then choose 1 start situation: team member or
   outside contributor.
2. Do the core path: the first contribution.
3. Choose 1 or more branches.

```mermaid
flowchart LR
  CP["Choose a project"]
  G["New to GitHub"]
  subgraph S["1 · Start situation (choose 1)"]
    TM["Team member<br/>write access"]
    OC["Outside contributor<br/>fork"]
  end
  F["2 · First contribution"]
  subgraph B["3 · Branches (choose 1 or more)"]
    IR["Issue reporter"]
    GC["Git collaborator"]
    PC["Persistent contributor"]
    CM["Community member"]
    CC["Code contributor"]
    MP["Mentored programme"]
    RT["Research team member"]
  end
  CP --> G
  G --> TM
  G --> OC
  TM --> F
  OC --> F
  F --> IR
  F --> GC
  F --> PC
  F --> CM
  F --> CC
  F --> MP
  TM --> RT
```

### A1 · Setup and start situations

#### Choose a project

- **Goal:** You choose a project that fits you and know how to reach its people.
- **Start:** No prerequisites.
- **Checkpoint:** Name the project and the reason for your choice. Post 1 good
  first question in an issue.
- **Sandbox needs:** 2–3 seeded projects with different activity and rules, a
  mentor actor.

```mermaid
flowchart LR
  A["Choose<br/>C82, C49, C10"] --> B["Observe<br/>C54, C52"] --> C["Connect<br/>C51"] --> K{{Checkpoint}}
```

#### New to GitHub

- **Goal:** You have a working GitHub account and can write Markdown.
- **Start:** No prerequisites.
- **Checkpoint:** Sign in with 2FA. Test the SSH key. Write a README with a
  heading and a list.
- **Sandbox needs:** an account on the forge, SSH access, notification settings.

```mermaid
flowchart LR
  A["Account<br/>C3, C9"] --> B["Access<br/>C4"] --> C["Notifications<br/>C8"] --> K{{Checkpoint}}
```

#### Team member

- **Goal:** You work in a shared repository with write access.
- **Start:** New to GitHub.
- **Checkpoint:** Accept the invitation. Clone the repository.
- **Sandbox needs:** an invitation from a maintainer actor.

```mermaid
flowchart LR
  A["Join<br/>C5"] --> B["Clone<br/>C6"] --> K{{Checkpoint}}
```

#### Outside contributor

- **Goal:** You work on a repository that you cannot write to.
- **Start:** New to GitHub.
- **Checkpoint:** Fork and clone the repository. Fix a seeded "permission
  denied" error. Sync the fork after an upstream change.
- **Sandbox needs:** a repository without write access for the player, an
  upstream change during the exercise.

```mermaid
flowchart LR
  A["Choose<br/>C6"] --> B["Fork<br/>C7, C58"] --> C["Fix the remote<br/>C25"] --> D["Sync<br/>C26"] --> K{{Checkpoint}}
```

### A2 · Core path: first contribution

- **Goal:** You get your first pull request merged.
- **Start:** 1 start situation.
- **Checkpoint:** A maintainer actor merges your pull request. This is the
  existing quest in `scenarios/first-contribution.md`.
- **Sandbox needs:** seeded issues with "good first issue", a maintainer actor,
  a reviewer actor, CI.

```mermaid
flowchart LR
  A["Orient<br/>C11, C12, C13, C14, C56, C55"] --> B["Claim<br/>C15, C1"] --> P["Prepare<br/>C57, C63, C62"] --> C["Change<br/>C20, C21, C33, C67"] --> D["Propose<br/>C29, C30, C31, C68, C69, C70, C71"] --> E["Revise<br/>C37, C38, C39, C78"] --> F["Close<br/>C47"] --> K{{Checkpoint}}
```

### A3 · Branches

#### Issue reporter

- **Goal:** You write issues that a maintainer can act on.
- **Start:** First contribution.
- **Checkpoint:** Write 1 bug report and 1 feature request. The maintainer actor
  accepts both without a question.
- **Sandbox needs:** a seeded bug that the player can find, issue templates, a
  maintainer actor that asks for missing details.

```mermaid
flowchart LR
  A["Ask<br/>C19"] --> B["Report<br/>C16, C17, C2"] --> C["Propose a large change<br/>C18"] --> K{{Checkpoint}}
```

#### Git collaborator

- **Goal:** You work in parallel with others without breaking their work.
- **Start:** First contribution.
- **Checkpoint:** Resolve a seeded merge conflict. Fix a failing CI check.
- **Sandbox needs:** a collaborator actor that pushes to the same file,
  pre-commit hooks, CI that can fail.

```mermaid
flowchart LR
  A["Sync<br/>C24, C22, C64"] --> B["Conflict<br/>C23, C27, C66"] --> C["Quality<br/>C28, C34, C65"] --> K{{Checkpoint}}
```

#### Persistent contributor

- **Goal:** You keep a pull request moving, also when it is slow or declined.
- **Start:** First contribution.
- **Checkpoint:** Follow up on a seeded pull request with no reply. Accept the
  rejection politely.
- **Sandbox needs:** a reviewer actor that does not answer for some time, a
  maintainer actor that declines the pull request.

```mermaid
flowchart LR
  A["Early feedback<br/>C32, C35, C36, C76"] --> B["Wait<br/>C45, C40, C72"] --> C["Outcome<br/>C41, C48"] --> K{{Checkpoint}}
```

#### Community member

- **Goal:** You help other contributors and take part in the community.
- **Start:** First contribution.
- **Checkpoint:** Introduce yourself in the welcome issue. Review the pull
  request of another contributor actor.
- **Sandbox needs:** a welcome issue, a pull request of a contributor actor.

```mermaid
flowchart LR
  A["Join<br/>C44"] --> B["Peer review<br/>C42, C43, C77"] --> C["Recognition<br/>C79, C83"] --> K{{Checkpoint}}
```

#### Code contributor

- **Goal:** You make a change to the code that the maintainers accept with few
  review rounds.
- **Start:** First contribution.
- **Checkpoint:** Change the behaviour of a function. Add a test and a release
  note. Build the docs.
- **Sandbox needs:** a code change that needs a test, a docs build, a
  release-note folder.

```mermaid
flowchart LR
  A["Understand<br/>C60, C61"] --> B["Docs<br/>C59, C74"] --> C["Larger change<br/>C73"] --> K{{Checkpoint}}
```

#### Mentored programme

- **Goal:** You apply to and work in a mentored programme such as Outreachy or
  Google Summer of Code.
- **Start:** First contribution.
- **Checkpoint:** Write a project proposal. Write 1 weekly update.
- **Sandbox needs:** a mentor actor, a proposal template, a weekly-update
  template.

```mermaid
flowchart LR
  A["Apply<br/>C81"] --> B["Report<br/>C80"] --> K{{Checkpoint}}
```

#### Research team member

- **Goal:** You become a productive member of a research software team in 90
  days.
- **Start:** Team member.
- **Checkpoint:** Own 1 deliverable. Give 1 short talk to the team.
- **Sandbox needs:** a meeting-notes page, a buddy actor, a supervisor actor.

```mermaid
flowchart LR
  A["Days 1–30<br/>C84, C85, C86, C88, C89"] --> B["Days 31–60<br/>C90, C93, C95"] --> C["Days 61–90<br/>C91, C92, C94"] --> D["Practice<br/>C96, C97"] --> K{{Checkpoint}}
```

## Part B · Maintainers

### Overview

A player does 3 steps:

1. Choose 1 start situation.
2. Do the core path.
3. Choose 1 or more roles. The roles follow the permission levels: triage,
   write, maintain, admin.

The self-care module belongs to each path.

```mermaid
flowchart LR
  subgraph S["1 · Start situation (choose 1)"]
    P[Promoted contributor]
    I[Inherited project]
    N[New project]
  end
  C["2 · Core path"]
  subgraph R["3 · Roles (choose 1 or more)"]
    T["Triager<br/>triage"]
    V["Reviewer<br/>write"]
    M["Release manager<br/>maintain"]
    CL["Community lead<br/>write"]
    G["Governance lead<br/>admin"]
    CT["Conduct team<br/>admin"]
  end
  H(["Self-care<br/>each path"])
  P --> C
  I --> C
  N --> C
  C --> T
  C --> V
  C --> CL
  V --> M
  CL --> G
  CL --> CT
  H -.- C
  H -.- R
```

### B1 · Start situations

#### Promoted contributor

- **Goal:** You move from contributor to maintainer with support from the team.
- **Start:** You contributed to the project several times. In the game: the
  first contribution and 1 branch of part A.
- **Checkpoint:** Post an introduction and your goals in an issue for the
  maintainers. Agree on a check-in date with your mentor.
- **Sandbox needs:** an issue for the maintainers, a mentor actor.

```mermaid
flowchart LR
  A["Orient<br/>M120, M28"] --> B["Connect<br/>M29, M30, M31, M33"] --> C["Grow<br/>M118, M119"] --> K{{Checkpoint}}
```

#### Inherited project

- **Goal:** You take over an existing project and know its state.
- **Start:** The former maintainer steps down.
- **Checkpoint:** Write a short state report: open issues, priorities, roadmap.
  Then decide: continue or archive.
- **Sandbox needs:** a project with old issues and outdated docs, a
  former-maintainer actor.

```mermaid
flowchart LR
  A["Hand over<br/>M111, M74, M75"] --> C["Reset<br/>M80, M45, M81"] --> K{{Checkpoint}}
  C -.->|no maintainer| D["Archive<br/>M89"]
```

#### New project

- **Goal:** You set up a project that is ready for contributors.
- **Start:** No prerequisites.
- **Checkpoint:** The repository has a README with a vision, `LICENSE`,
  `CONTRIBUTING.md` with an AI policy, `CODE_OF_CONDUCT.md`, `SECURITY.md`,
  `CITATION.cff`, templates, branch protection, and CI.
- **Sandbox needs:** an empty repository, admin permission, CI.

```mermaid
flowchart LR
  A["Describe<br/>M81, M79"] --> L["Licence<br/>M126, M127, M128, M129, M130"] --> B["Rules<br/>M70, M71, M67, M90, M137, M149"] --> C["Templates<br/>M72"] --> D["Protect<br/>M73, M82"] --> E["Automate<br/>M76, M77, M78"] --> F["Cite<br/>M159, M160, M161, M162"] --> K{{Checkpoint}}
```

### B2 · Core path

- **Goal:** You handle a typical issue and pull request from the first reply to
  the merge or the close.
- **Start:** 1 start situation. Write permission.
- **Checkpoint:** Handle 1 seeded issue and 1 seeded pull request to the end.
  Decline 1 out-of-scope pull request politely.
- **Sandbox needs:** an actor that opens an issue and a pull request and answers
  the review, an out-of-scope pull request, CI.

```mermaid
flowchart LR
  A["Notice<br/>M3"] --> B["Answer<br/>M4, M15, M16, M17"] --> C["Decide<br/>M7, M24, M5"]
  C --> D["Review and merge<br/>M21, M23, M55, M6, M22, M61"] --> F["Close<br/>M18"] --> K{{Checkpoint}}
  C --> E["Say no<br/>M8, M9"] --> F
```

### B3 · Roles

#### Triager

- **Goal:** You turn new issues into clear, actionable items.
- **Start:** Core path. Triage permission.
- **Checkpoint:** Triage 5 seeded issues: a duplicate, a bug without steps, a
  good first issue, spam, a stale issue.
- **Sandbox needs:** a label set, seeded issues of each type, a reporter actor
  that answers questions.

```mermaid
flowchart LR
  A["Routine<br/>M52, M25"] --> B["Sort<br/>M1, M44, M41"] --> C["Check<br/>M38, M39, M40"] --> D["Act<br/>M42, M47, M2, M43, M14, M48, M144"] --> E["Clean up<br/>M51, M50, M20, M145"] --> K{{Checkpoint}}
```

#### Reviewer

- **Goal:** You review and merge pull requests so that contributors come back.
- **Start:** Core path. Write permission.
- **Checkpoint:** Review 3 seeded pull requests: 1 ready to merge, 1 that needs
  changes, 1 with a merge conflict.
- **Sandbox needs:** seeded pull requests, a contributor actor that answers the
  review, CI.

```mermaid
flowchart LR
  A["Read<br/>M57, M54, M56, M69, M131"] --> B["Respond<br/>M100, M101, M68, M62, M141, M146"] --> C["Unblock<br/>M58, M59, M65, M63"] --> D["Finish<br/>M60, M66, M64"] --> K{{Checkpoint}}
```

#### Release manager

- **Goal:** You publish a new version that users can trust.
- **Start:** Reviewer. Maintain permission.
- **Checkpoint:** Release a new version of tinystats with a version number, a
  changelog entry, and a tag.
- **Sandbox needs:** tags and releases, a changelog file, merged changes since
  the last release, a substitute for Zenodo.

```mermaid
flowchart LR
  A["Plan<br/>M46, M53, M83"] --> B["Prepare<br/>M84, M87, M88, M134, M135"] --> C["Publish<br/>M85, M86, M163, M164"] --> K{{Checkpoint}}
```

#### Community lead

- **Goal:** You keep contributors motivated and the tone kind.
- **Start:** Core path.
- **Checkpoint:** Guide a newcomer actor to a merged first pull request. Answer
  1 hostile comment.
- **Sandbox needs:** a newcomer actor, a hostile actor, a "cookie licking"
  actor.

```mermaid
flowchart LR
  A["Welcome<br/>M105, M104"] --> B["Delegate<br/>M98, M99, M103"] --> C["Recognise<br/>M102, M106"] --> D["Protect<br/>M11, M19, M112"] --> E["Redirect<br/>M117"] --> K{{Checkpoint}}
```

#### Governance lead

- **Goal:** You make decisions in public and share responsibility.
- **Start:** Community lead. Admin permission.
- **Checkpoint:** Write `GOVERNANCE.md` and an AI contribution policy for
  tinystats. Decide on 1 seeded request for commit access.
- **Sandbox needs:** a request for commit access, a silent maintainer actor, a
  fork announcement, a request to change the licence.

```mermaid
flowchart LR
  A["Document<br/>M115, M107, M113"] --> B["Decide<br/>M26, M108, M114"] --> P["AI policy<br/>M136, M137, M138, M139, M140, M142, M143, M147"] --> Q["Licence policy<br/>M132, M133"] --> C["Change roles<br/>M109, M110"] --> D["Handle conflict<br/>M116"] --> K{{Checkpoint}}
```

#### Conduct team

- **Goal:** You handle a conduct report fairly, fast, and in confidence.
- **Start:** Community lead. Admin permission, so that you can block a user.
- **Checkpoint:** Handle 1 seeded conduct report from the receipt to the
  outcome. Handle 1 appeal.
- **Sandbox needs:** a reporter actor, a reported actor, a committee member with
  a conflict of interest.

```mermaid
flowchart LR
  A["Prepare<br/>M148, M149"] --> B["Receive<br/>M150, M151"] --> C["Investigate<br/>M152, M153, M154"] --> D["Decide<br/>M155, M156"] --> E["Follow up<br/>M157, M158"] --> K{{Checkpoint}}
```

### Self-care module

- **Goal:** You keep your workload sustainable.
- **Start:** Each path includes this module.
- **Checkpoint:** Publish your availability. Name 1 co-maintainer who covers
  your break.
- **Sandbox needs:** a profile status or a pinned issue.

```mermaid
flowchart LR
  A["Limits<br/>M121, M125"] --> B["Check<br/>M122"] --> C["Share the work<br/>M32, M123, M124"] --> K{{Checkpoint}}
```
