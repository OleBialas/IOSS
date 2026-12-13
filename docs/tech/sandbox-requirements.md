# Sandbox requirements

This file lists the features that the learning sandbox must have. The source is
the **Sandbox needs** field of each path in
[learning-paths.md](../design/learning-paths.md).

Each requirement has an ID and the paths that need it. Use the ID when you plan
or track the work.

The sandbox has no chat, mailing list, forum, or private report channel. See
"Outside the sandbox" in [learning-paths.md](../design/learning-paths.md).

## 1 · Forge and accounts

| ID | Requirement | Paths |
| :-- | :-- | :-- |
| F1 | The player has an account on the forge. The account supports 2FA. | New to GitHub |
| F2 | The player can add an SSH key and test it. | New to GitHub |
| F3 | The player can change the notification settings. | New to GitHub |
| F4 | The player can set a profile status. | Self-care |
| F5 | The sandbox sets the permission level of the player for each path: read, triage, write, maintain, admin. | Outside contributor, New project, B2 core path, Triager, Reviewer, Release manager, Governance lead, Conduct team |
| F6 | An actor can invite the player to a repository. | Team member |
| F7 | The player can fork a repository. The player can sync the fork with the upstream repository. | Outside contributor |
| F8 | The player can set branch protection. | New project |
| F9 | The player can block a user. | Conduct team |

## 2 · Repositories and files

| ID | Requirement | Paths |
| :-- | :-- | :-- |
| R1 | 2–3 seeded projects. Each project has a different activity level and different rules. | Choose a project |
| R2 | An empty repository. | New project |
| R3 | A project with old issues and outdated docs. | Inherited project |
| R4 | The tinystats project. | Release manager, Governance lead |
| R5 | Issue templates. | Issue reporter |
| R6 | A proposal template and a weekly-update template. | Mentored programme |
| R7 | A changelog file or a release-note folder. | Code contributor, Release manager |
| R8 | A docs build that the player can run. | Code contributor |
| R9 | A code change that needs a test. | Code contributor |
| R10 | A seeded bug that the player can find. | Issue reporter |
| R11 | A label set. | Triager |
| R12 | A meeting-notes page. | Research team member |

## 3 · Issues and pull requests

| ID | Requirement | Paths |
| :-- | :-- | :-- |
| I1 | Seeded issues with the "good first issue" label. | A2 core path |
| I2 | 5 seeded issues: a duplicate, a bug without steps, a good first issue, spam, a stale issue. | Triager |
| I3 | 3 seeded pull requests: 1 ready to merge, 1 that needs changes, 1 with a merge conflict. | Reviewer |
| I4 | An out-of-scope pull request. | B2 core path |
| I5 | A pull request from a contributor actor. | Community member |
| I6 | A pull request with no reply. | Persistent contributor |
| I7 | Merged changes since the last release. | Release manager |
| I8 | A pinned issue. | Self-care |
| I9 | A request for commit access. | Governance lead |
| I10 | A fork announcement. | Governance lead |
| I11 | A request to change the licence. | Governance lead |
| I12 | A welcome issue for newcomers. | Community member |
| I13 | An issue for the maintainers. | Promoted contributor |

## 4 · Git, CI, and releases

| ID | Requirement | Paths |
| :-- | :-- | :-- |
| G1 | CI that runs on each pull request. CI can pass or fail. | A2 core path, Git collaborator, New project, B2 core path, Reviewer |
| G2 | Pre-commit hooks. | Git collaborator |
| G3 | A seeded "permission denied" error on push. | Outside contributor |
| G4 | An upstream change during the exercise. | Outside contributor |
| G5 | A merge conflict. A collaborator actor pushes to the same file as the player. | Git collaborator |
| G6 | Tags and releases. | Release manager |
| G7 | A substitute for Zenodo. | Release manager |

## 5 · Actors

An actor is a character that the sandbox controls. Each actor must do the
behaviour in the table.

| ID | Actor | Behaviour | Paths |
| :-- | :-- | :-- | :-- |
| A1 | Mentor | Gives guidance. Agrees on a check-in date. | Choose a project, Mentored programme, Promoted contributor |
| A2 | Maintainer | Sends an invitation. | Team member |
| | | Merges the pull request of the player. | A2 core path |
| | | Asks for missing details in an issue. Accepts a complete issue. | Issue reporter |
| | | Declines a pull request. | Persistent contributor |
| A3 | Reviewer | Reviews the pull request of the player. | A2 core path |
| | | Does not answer for some time. | Persistent contributor |
| A4 | Collaborator | Pushes to the same file as the player. | Git collaborator |
| A5 | Contributor | Opens a pull request. | Community member |
| | | Opens an issue and a pull request. Answers the review. | B2 core path, Reviewer |
| A6 | Buddy | Helps the player in the first 90 days. | Research team member |
| A7 | Supervisor | Assigns a deliverable. Listens to a talk. | Research team member |
| A8 | Former maintainer | Steps down. Hands over the project. | Inherited project |
| A9 | Reporter | Answers questions about an issue. | Triager |
| | | Sends a conduct report. Appeals the outcome. | Conduct team |
| A10 | Reported person | Is the subject of a conduct report. | Conduct team |
| A11 | Committee member | Has a conflict of interest. | Conduct team |
| A12 | Newcomer | Needs guidance to a first merged pull request. | Community lead |
| A13 | Hostile commenter | Writes a hostile comment. | Community lead |
| A14 | Cookie licker | Claims an issue. Then does no work. | Community lead |
| A15 | Silent maintainer | Does not answer. | Governance lead |

## 6 · Requirements for all paths

The paths do not state these requirements directly. They follow from the
requirements above.

| ID | Requirement | Reason |
| :-- | :-- | :-- |
| X1 | The sandbox can schedule events in game time. | G4, A3, and I2 need a delay or a change during the exercise. |
| X2 | The sandbox can check each checkpoint. | Each path ends with a checkpoint. |
| X3 | The sandbox can reset a path to its start state. | Seeded content changes during the exercise. |
| X4 | The sandbox can give the player a start state from an earlier path. | Many paths start after another path. |
