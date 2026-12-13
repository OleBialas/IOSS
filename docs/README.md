# IOSS documentation

## Pitch

IOSS (Interactive Open Source Simulator) teaches people to contribute to
research software. Learners play through real open-source workflows in a
sandbox: a local Forgejo instance with a practice repository
([tinystats](https://github.com/florence-bockting/tinystats)), simulated
community members, and CI. Nothing reaches GitHub.

Learners choose between two paths. The contributor path covers issues, Git, the
development environment, tests, pull requests, and code review. The maintainer
path covers triage, reviews, feedback to newcomers, disagreements, and project
documentation. Learners practise alone with AI guidance or together with other
learners, where each learner takes one role in a simulated project.

### Design pillars

- Practice over reading: learners do the open-source tasks themselves and see
  the outcome.
- People first: communication, collaboration, and respect are part of every
  task.
- Humans first, LLMs as backup: AI explains concepts and gives feedback. It does
  not write contributions that the learner cannot explain or maintain.
- Contributors and maintainers: both roles get their own path, because both need
  skills that documentation alone does not teach.

### Out of scope

- AI that makes the contribution for the learner.
- Practice on real GitHub projects. All play happens in the local sandbox.

### Current stage

IOSS started at a hackathon and is in development. The sandbox and a draft of
the first scenario ([first-contribution.md](../scenarios/first-contribution.md))
exist. The [website](https://olebialas.github.io/IOSS/) describes the goal, and
many features are still missing.

Source: the IOSS [website](../site/index.qmd).

## Folders

| Folder | Contents |
| :-- | :-- |
| [research/](research/) | Sources and comparisons: related work, game design methods, hosting options. |
| [design/](design/) | How the game works: learning paths and quests. |
| [content/](content/) | The task tables for each role and their references. |
| [tech/](tech/) | What the sandbox must do. |
| [playtests/](playtests/) | One file for each playtest session. Copy [template.md](playtests/template.md). |
| [meetings/](meetings/) | Meeting notes. |
