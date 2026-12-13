# Related work

This file lists games, tutorials, and courses that teach open-source
collaboration. For each work, it states what IOSS can reuse and what IOSS does
differently.

Each claim comes from the linked source. The parts "IOSS can reuse", "IOSS
adds", and "Lesson for IOSS" are our own proposals. The sources were checked on
2026-12-13.

For the design methods from the game industry, see
[game-design-research.md](game-design-research.md).

## Overview

| Work | Players | Platform | Roles | Section |
| :-- | :-- | :-- | :-- | :-- |
| Open-Source Collaboration Game | 2 maintainers, up to 7 teams | GitHub | maintainers, contributor teams | 1.1 |
| Carpentries Owner/Collaborator exercise | 2 | GitHub | owner, collaborator | 1.2 |
| SimulES-W | several | digital game | software engineer, technical coordinator, project manager, quality controller | 1.3 |
| Phoenix Project simulation | 8–12 | workshop | business roles, IT roles | 1.3 |
| Problems and Programmers | 2 | card game | 2 project leaders | 1.3 |
| Diniz et al. | students | GitLab, real project | contributor | 2.1 |
| OSSDoorway | students | GitHub, real projects | contributor | 2.1 |
| The Wikipedia Adventure | 1 | Wikipedia | newcomer | 2.2 |
| GitHub Skills | 1 | GitHub | learner, bot | 3.1 |
| First Contributions | 1 | GitHub | contributor | 3.1 |
| Oh My Git! | 1 | desktop game, real Git | – | 3.2 |
| Learn Git Branching | 1 | web app | – | 3.2 |
| SimSE | 1 | computer simulation | project manager | 3.3 |

---

## 1 · Multiplayer games with roles

### 1.1 The Open-Source Collaboration Game

- **Source:**
  [fs-ise/open-source-collaboration-game](https://github.com/fs-ise/open-source-collaboration-game/tree/main),
  [DOI 10.5281/zenodo.13323591](https://doi.org/10.5281/zenodo.13323591).
  Licence: CC-BY 4.0. Offered by Digital Work, Otto-Friedrich-Universität
  Bamberg.
- **Paper:** Wagner & Thurner (2025) describe a lecture with a four-hour session
  on the game.
- **Goals:** learn "forks, pull requests, merges, and issues". Apply them "in a
  realistic setting of multiple contributors without requiring time to write
  code".
- **Setting:** the students simulate a small open-source community. The
  community updates the docs of an example project.
- **Players:** 2 maintainers. Up to 7 contributor teams of 1–3 students.
- **Structure:** the game runs in rounds. Maintainer rounds and contributor
  rounds alternate. Each role has 1 playbook for each round.

| Round | Who | Playbook | Action |
| :-- | :-- | :-- | :-- |
| 1 | Maintainers | M1 | Create the project. Ask for contributions. |
| 2 | Contributors | C1–C7 | Each team works on its issue. |
| 3 | Maintainers | M2 | Review the contributions. Assign them to issues. |
| 2 again | Contributors | C1-r2 to C7-r2 | Update `nav_order`. Add links to other pages. Group 7 has a separate playbook. |
| 4 | Maintainers | M3 | Conclude the session. Give a brief outlook. |
| 5 | All | – | Take notes on the changes and the workflow. |

- **Details from the playbooks:**
  - Contributors fork the repository
    ([contribute-to-docs.md](https://github.com/fs-ise/open-source-collaboration-game/blob/main/contribute-to-docs.md)).
  - The maintainers create 3 issues. They link the pull requests to the issues.
    They decline an out-of-scope pull request politely and add the label
    `wontfix` ([playbook
    M2](https://github.com/fs-ise/open-source-collaboration-game/blob/main/playbook-M2.md)).
  - The declined team continues on its own fork. The team invites others to
    contribute to that fork ([playbook
    C7-r2](https://github.com/fs-ise/open-source-collaboration-game/blob/main/playbook-C7-r2.md)).
  - The maintainers merge the pull requests with 3 merge types: merge commit,
    rebase, and squash ([playbook
    M3](https://github.com/fs-ise/open-source-collaboration-game/blob/main/playbook-M3.md)).
  - GitHub Actions deploys the docs website ([playbook
    M1](https://github.com/fs-ise/open-source-collaboration-game/blob/main/playbook-M1.md)).
- **Teaching approach:** students practise collaboration "without the need for
  local setup or SSH connection" (Wagner & Thurner, 2025).
- **IOSS can reuse:** the rounds, a playbook for each role, the declined pull
  request, the fork after a decline, and the closing notes.
- **IOSS adds:** features that we did not find in the playbooks: local Git, CI
  tests, a planned merge conflict, triage labels, a release, and bots that fill
  missing roles.

### 1.2 The Carpentries Owner/Collaborator exercise

- **Source:** the episode
  [Collaborating](https://swcarpentry.github.io/git-novice/08-collab.html) in
  *Version Control with Git* by Software Carpentry.
- **Players:** pairs. One person is the "Owner". The other person is the
  "Collaborator". "The goal is that the Collaborator add changes into the
  Owner's repository." At the end, the 2 persons switch roles.
- **Instructor notes:** 2 instructors can play the owner and the collaborator.
  "If it is possible, try to use two projectors" ([instructor
  notes](https://swcarpentry.github.io/git-novice/instructor/instructor-notes.html)).
- **Conflict exercise in the NCEAS course:** the Owner and the Collaborator each
  commit a change "on the same line". Then they resolve the conflict. Then they
  switch roles ([NCEAS coreR, session
  11](https://learning.nceas.ucsb.edu/2024-10-coreR/session_11.html)).
- **IOSS can reuse:** the planned conflict on the same line, and the role swap.
- **IOSS adds:** a conflict between 2 pull requests, where 1 pull request is
  merged first.

### 1.3 Software engineering simulations with roles

- **SimulES-W:** the paper calls it a "collaborative board game". Its abstract
  calls it "a digital version of SimulES". Players "perform different roles,
  such as software engineer, technical coordinator, project manager and quality
  controller" ([Suescún et al., 2018](https://doi.org/10.13053/cys-22-3-2711)).
- **The Phoenix Project simulation** by GamingWorks: 1 day, 8–12 participants.
  Players take business roles (Retail Operations, Human Resources, Finance) or
  IT roles. They work in 3 rounds
  ([GamingWorks](https://www.gamingworks.nl/business-simulations/the-phoenix-project/)).
- **Problems and Programmers:** a turn-based competitive card game. 2 players
  are project leaders in the same company. They get the same project. The first
  player to finish wins ([Navarro, Baker & van der
  Hoek](https://ics.uci.edu/~emilyo/papers/ICSIE2004.pdf)).
- **IOSS can reuse:** a fixed number of rounds in 1 session.
- **IOSS adds:** the real tools of open-source work: a forge, Git, and CI.

---

## 2 · Quests on real platforms

### 2.1 Gamified onboarding to real open-source projects

- **Diniz et al. (2017)** implemented "four gaming elements (Quests, Points,
  Ranking, and Levels) in GitLab". 17 students used them in the real project
  JabRef. The quest element "helped to guide participants and keep them
  motivated" ([PDF](https://igor.pro.br/publications/conf-icse-DinizSGS17.pdf)).
- **OSSDoorway (2025)** guides students through quests. After the quests,
  students should "(i) understand the GitHub contribution process, (ii) interact
  with other project members, and (iii) make a contribution". 29 students filled
  in a self-efficacy questionnaire before and after use ([arXiv
  2502.07986](https://arxiv.org/abs/2502.07986)).
- **Santos et al. (2024)** surveyed 115 students about game elements. They
  suggest quests for "incremental and smaller manageable contributions like bug
  reporting and documentation updates" ([arXiv
  2407.04674](https://arxiv.org/abs/2407.04674)).
- **IOSS can reuse:** quests as issues, and the self-efficacy questionnaire
  before and after the game.
- **IOSS does differently:** IOSS uses a sandbox, not real projects. The sandbox
  does not use the time of real maintainers.

### 2.2 The Wikipedia Adventure

- The Wikipedia Adventure is "an interactive tutorial that offers a structured
  and gamified introduction to Wikipedia". It has 7 missions. Players who
  complete all missions earn 15 badges ([Narayan et al.,
  2017](https://mako.cc/academic/narayan_etal-the_wikipedia_adventure-cscw2017.pdf)).
- In a survey, users "perceived TWA as engaging and well-designed for
  newcomers".
- In a field experiment, 1,751 users received an invitation. 386 of them (22 %)
  completed at least some part of the tutorial.
- The authors "find no effect of either using the tutorial or of being invited
  to do so over a period of 180 days".
- **Lesson for IOSS:** a liked tutorial does not guarantee later contributions.
  Plan an evaluation that measures later activity, not only satisfaction.

---

## 3 · Single-player tutorials and games

### 3.1 Tutorials in a real GitHub repository

- **GitHub Skills:** the learner copies the exercise repository
  ([skills/introduction-to-github](https://github.com/skills/introduction-to-github)).
  A GitHub Actions workflow creates an issue and comments on it. A workflow for
  each step checks the work, for example the branch name `my-first-branch`
  ([workflows](https://github.com/skills/introduction-to-github/tree/main/.github/workflows)).
- **First Contributions:** the learner forks the repository, clones the fork,
  adds their name to `Contributors.md` and opens a pull request
  ([firstcontributions/first-contributions](https://github.com/firstcontributions/first-contributions)).
- **IOSS can reuse:** a workflow that checks each step and comments on the quest
  issue. This is requirement X2 in
  [sandbox-requirements.md](../tech/sandbox-requirements.md).

### 3.2 Git games without a forge

- **Oh My Git!** is "an open-source game about learning Git" for Linux, macOS,
  and Windows. It "visualizes the internal structures of Git repositories in
  realtime". It has a playing-card interface for beginners and a terminal with
  "a 'real' Git". It focuses on remotes and on workflows with several
  repositories ([ohmygit.org](https://ohmygit.org/)). Licence: Blue Oak Model
  License 1.0.0 ([GitHub](https://github.com/git-learning-game/oh-my-git)).
- **Learn Git Branching** is "a git repository visualizer, sandbox, and a series
  of educational tutorials and challenges". The command `build level` creates a
  level and shows it as JSON. Others can import that level
  ([GitHub](https://github.com/pcottle/learnGitBranching); [web
  app](https://learngitbranching.js.org/)).
- **IOSS can reuse:** a visual Git graph for the rebase and the merge conflict,
  and levels as data files.

### 3.3 SimSE

- SimSE "is a single-player game in which the player takes on the role of
  project manager of a team of developers". The tasks include "hiring and
  firing, assigning tasks, monitoring progress". A model builder specifies the
  entities of a simulation ([Navarro, Baker & van der
  Hoek](https://ics.uci.edu/~emilyo/papers/ICSIE2004.pdf)).
- **IOSS can reuse:** the idea of a model builder. Teachers then write their own
  scenarios.

---

## 4 · Gap

We found no work that has all of these features:

1. Several players with different permission levels on 1 forge.
2. Contributor roles and maintainer roles: triage, review, release.
3. Forks, CI tests, a planned merge conflict, and a release in 1 scenario.
4. Bots that play a role when a player is missing.
5. A path from contributor to maintainer.

The Open-Source Collaboration Game is the closest work. It has maintainers and
contributors on GitHub, forks, a declined pull request, and merge types.

## 5 · Further leads

These leads need more reading:

- [POSSE](https://opensource.com/education/11/8/teaching-open-source-has-posse),
  the "Professors' Open Source Summer Experience": the professors commit to
  involve the students of at least 1 course in open-source contribution.
- A large study of OSS courses and student perceptions: [Salerno et al., arXiv
  2304.14628](https://arxiv.org/abs/2304.14628).
- [arXiv 2405.11965](https://arxiv.org/abs/2405.11965) cites a course where
  extra points for pull requests "prompted students to submit pull requests
  lacking genuine contributions". That course then stopped the extra points.

## References

- Arnab, S., Lim, T., Carvalho, M. B., Bellotti, F., de Freitas, S., Louchart,
  S., Suttie, N., Berta, R., & De Gloria, A. (2015). Mapping learning and game
  mechanics for serious games analysis. *British Journal of Educational
  Technology, 46*(2), 391–411.
- Diniz, G. C., Silva, M. A. G., Gerosa, M. A., & Steinmacher, I. (2017). Using
  gamification to orient and motivate students to contribute to OSS projects.
  *2017 IEEE/ACM 10th International Workshop on Cooperative and Human Aspects of
  Software Engineering (CHASE)*. <https://doi.org/10.1109/chase.2017.7>
- Narayan, S., Orlowitz, J., Morgan, J., Hill, B. M., & Shaw, A. (2017). The
  Wikipedia Adventure: Field evaluation of an interactive tutorial for new
  users. *Proceedings of the 2017 ACM Conference on Computer Supported
  Cooperative Work and Social Computing*.
  <https://doi.org/10.1145/2998181.2998307>
- Navarro, E. O., Baker, A., & van der Hoek, A. (n.d.). *Teaching software
  engineering using simulation games*.
  <https://ics.uci.edu/~emilyo/papers/ICSIE2004.pdf>
- Santos, I., Felizardo, K. R., Gerosa, M. A., & Steinmacher, I. (2024). Game
  elements to engage students learning the open source software contribution
  process. *2024 IEEE Symposium on Visual Languages and Human-Centric Computing
  (VL/HCC)*. <https://doi.org/10.1109/vl/hcc60511.2024.00017>
- Santos, I., Felizardo, K. R., Sarma, A., Steinmacher, I., & Gerosa, M. A.
  (2025). OSSDoorway: A gamified environment to scaffold student contributions
  to open source software. *2025 IEEE/ACM 37th International Conference on
  Software Engineering Education and Training (CSEE&T)*.
  <https://doi.org/10.1109/cseet66350.2025.00041>
- Suescún, E., Leite, J. C. S. P., Werneck, V., Mazo, R., Vallejo, P., Toro, M.,
  Velasquez, D., Cardona, J. F., & Rincón, R. (2018). SimulES-W: A collaborative
  game to improve software engineering teaching. *Computación y Sistemas,
  22*(3), 953–983. <https://doi.org/10.13053/cys-22-3-2711>
- Wagner, G. (2024). *The Open-Source Collaboration Game* (0.1.0). Zenodo.
  <https://doi.org/10.5281/zenodo.13323591>
- Wagner, G., & Thurner, L. (2025). Teaching tip: Rethinking how we teach Git:
  Pedagogical recommendations and practical strategies for the information
  systems curriculum. *Journal of Information Systems Education, 36*(1), 1–12.
  <https://doi.org/10.62273/BTKM5634>
