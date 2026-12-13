# How game designers organise quests and multiplayer scenarios

This file collects methods from game design. It applies each method to the
scenario in [multiplayer-quests.md](../design/multiplayer-quests.md).

Each claim in "What designers do" comes from the linked source. The parts "Use
in IOSS" are our own proposals. The sources were checked on 2026-12-13.

## Summary

| Method | Question it answers | Use in IOSS |
| :-- | :-- | :-- |
| 1 · Quest document | What does each quest contain? | A fixed template for each quest issue |
| 2 · Dependency chart | Which objective needs which other objective? | Find bottlenecks and waiting time |
| 3 · Acts and bottlenecks | Where are the milestones? | 1 milestone at the end of each act |
| 4 · Flow structures | How parallel is the play? | Match the parallel paths to the number of players |
| 5 · Interdependent roles | Why does each role matter? | Check each role with the "bot test" |
| 6 · Rounds and playbooks | How does a classroom run it? | An existing GitHub game uses this model |
| 7 · LM-GM | Does each game action teach something? | Map each task to a learning mechanic and a game mechanic |

---

## 1 · Quest document

**What designers do**

- gamedesign.gg recommends a one-page document for each quest with the same
  fields: hook, giver, prerequisites, objectives, obstacles, branch points,
  terminal states, rewards, state changes, and assets required
  ([gamedesign.gg](https://gamedesign.gg/articles/quest-design/)).
- In Kingdom Come: Deliverance, "quests consist of objectives - nodes connected
  with edges (transitions)". Objectives are "persistent 5-state" variables ([KCD
  quest system
  documentation](https://modding.wiki/en/kingdomcomedeliverance/developers/quest-system-documentation)).
- StraySpark lists what a quest system needs. Examples are a state machine with
  the states Available, Active, Completed, and Failed, and listeners for game
  events that update the objectives
  ([StraySpark](https://www.strayspark.studio/blog/designing-quest-system-players-want-to-complete)).
- The Open Quest Format stores a quest as a flat list of steps. The steps refer
  to each other by ID. The format lives outside any one engine ([Open Quest
  Format](https://mederic.me/blog/oqf-what-every-quest-has-in-common/)).
- The blog "On Quest Design" proposes a structure for a quest design document.
  It starts with quick info and event/goal graphs. Then it describes a chain of
  events in sections and scenes. The author applies the structure to a quest
  from The Witcher 2 ([On Quest Design
  #15](https://onquestdesign.blogspot.com/2021/04/15-quest-design-documents-and-witcher-2.html)).

**Use in IOSS**

- Add these fields to each quest issue: prerequisites, giver, terminal states,
  and state changes.
- A tick box is an objective. A forge event ticks it: "issue opened", "label
  added", "pull request merged". This is the checkpoint check X2 in
  [sandbox-requirements.md](../tech/sandbox-requirements.md).
- Keep the quests as data files, for example YAML. The sandbox then opens the
  issues from the data.

## 2 · Dependency chart

**What designers do**

- Ron Gilbert calls the puzzle dependency chart "one of the (if not THE) most
  useful tool for designing adventure games". He relied on these charts for the
  puzzle design of Monkey Island ([Gilbert,
  2014](https://grumpygamer.com/puzzle_dependency_charts/)).
- Gilbert warns: "Don't confuse it with a flow chart, it's not a flow chart". In
  his example, 2 puzzles connect into 1 node "since they both need to be done"
  ([Gilbert, 2014](https://grumpygamer.com/puzzle_dependency_charts/)).
- The nodes are puzzles. The edges are dependencies. An edge "can be labeled
  with the 'thing' which is received from the first puzzle" ([Game Developer:
  Puzzle Dependency Graph
  Primer](https://www.gamedeveloper.com/design/puzzle-dependency-graph-primer)).
- The charts show "where the design gets too linear or too unwieldy with choice"
  ([Gilbert, 2014](https://grumpygamer.com/puzzle_dependency_charts/)).
- An analysis of LucasArts games shows long linear parts and "puzzle
  bottlenecks" in The Dig ([Puzzle Dependency
  Charts](https://dreamsofgerontius.com/2019/06/01/puzzle-dependency-charts/)).
- Gilbert finds it slow to move the boxes by hand. He uses OmniGraffle. He used
  graphviz for DeathSpank ([Gilbert,
  2014](https://grumpygamer.com/puzzle_dependency_charts/)).

**Use in IOSS**

- Draw 1 dependency chart for each scenario. A node is a tick box of a quest. An
  edge label is the forge event that the next node needs.
- A narrow part of the chart is a part where only 1 player can act. The other
  players wait there.
- Mermaid draws the layout from text, like graphviz.

## 3 · Acts and bottlenecks

**What designers do**

- A finished chart shows "a lot of little sub-diamond shaped expansion and
  contraction of puzzles". Solving 1 puzzle opens 2 or 3 new ones. These
  collapse to a single solution ([Gilbert,
  2014](https://grumpygamer.com/puzzle_dependency_charts/)).
- Gilbert designs in acts. "Each act ends with a bottle neck to the next act."
  This "gives players a sense of completion" ([Gilbert,
  2014](https://grumpygamer.com/puzzle_dependency_charts/)).
- A beat chart gives "a 'map' of the structure of your game". Its required
  elements include the level name, the story elements, and the estimated play
  time of each level (Rogers, 2010, *Level Up! The Guide to Great Video Game
  Design*, Wiley).
- The Level Design Book documents beats in 3 forms: a beat sheet, a flowchart,
  and an intensity plot. It advises: "Instead of one big flowchart, break it up
  into several smaller flowcharts" ([Level Design Book:
  Pacing](https://book.leveldesignbook.com/process/preproduction/pacing)).

**Use in IOSS**

- Make each milestone a bottleneck. The diagram below applies this to the
  current scenario.
- Add an estimated time to each act. Then a teacher can plan a session.

```mermaid
flowchart LR
  subgraph A1["Act 1 · Report"]
    B12["B opens #12"] & A13["A opens #13"] --> RV1["Reviewer replies"] --> T1["Triager labels<br/>and reproduces"]
  end
  M1{{"Milestone 1<br/>#12 and #13 confirmed"}}
  subgraph A2["Act 2 · Claim"]
    CA["A claims #12"] --> THB["B thanks A"]
    CB["B claims #13"] --> THA["A thanks B"]
    CA & CB --> AS["Reviewer assigns"]
  end
  M2{{"Milestone 2<br/>both issues assigned"}}
  subgraph A3["Act 3 · Fix"]
    PRB["B opens PR"] --> MB["Reviewer merges B"]
    PRA["A opens PR"] --> CF["Merge conflict<br/>in R/mean.R"]
    MB --> CF
  end
  M3{{"Milestone 3<br/>#13 closed, conflict open"}}
  subgraph A4["Act 4 · Review"]
    PEER["B reviews A"] & REV["Reviewer requests changes"] --> FIX["A rebases and fixes"] --> MA["Reviewer merges A"]
  end
  M4{{"Milestone 4<br/>#12 closed"}}
  subgraph A5["Act 5 · Release"]
    REL["Release manager<br/>tags v0.3.1"]
  end
  M5{{"Milestone 5<br/>0.3.1 released"}}
  T1 --> M1 --> CA & CB
  AS --> M2 --> PRB & PRA
  CF --> M3 --> PEER & REV
  MA --> M4 --> REL --> M5
```

## 4 · Flow structures

**What designers do**

Wiemker et al. describe 3 puzzle paths for escape rooms ([Wiemker et
al.](https://thecodex.ca/wp-content/uploads/2016/08/00511Wiemker-et-al-Paper-Escape-Room-Games.pdf)):

| Path | Description | Effect |
| :-- | :-- | :-- |
| Linear | "The puzzles must be done in order." | Easier for players to solve and for owners to design. A bottleneck "leaves the rest of the team doing nothing". |
| Open | The puzzles "can be worked on in any order". The final puzzle needs all other puzzles. | Harder to start. "Conducive to large groups of players". |
| Multi-linear | "A series of linear path puzzles which can be done in parallel". Paths can intersect or have different end points. | Paths can be open from the start or revealed during the game. |

- An escape room often has a team leader who guides "different people to work on
  different areas". The leader is most useful in open and multi-linear rooms
  ([Wiemker et
  al.](https://thecodex.ca/wp-content/uploads/2016/08/00511Wiemker-et-al-Paper-Escape-Room-Games.pdf)).
- A linear flow lets the designers increase the difficulty step by step. The
  game master can anticipate the order of the puzzles ([Magic Escape
  Rooms](https://www.magicescaperooms.com/blog/escape-room-design)).
- A non-linear flow keeps the whole group busy. When 1 player is stuck, the
  others continue. The difficulty is harder to balance ([Magic Escape
  Rooms](https://www.magicescaperooms.com/blog/escape-room-design)).

**Use in IOSS**

- The current scenario is multi-linear. A and B each follow 1 path. The paths
  meet at the merge conflict and at the release.
- The sandbox can reveal a path during the game with a scheduled event (X1).
- Acts 4 and 5 are linear. The side quests fill the waiting time there.
- A larger group can add paths with more contributor pairs. The release then
  collects more fixes.

## 5 · Interdependent roles

**What designers do**

- Asymmetric games give players distinct gameplays. These "can differ at
  different levels (e.g. character abilities, goals, information)" ([Gonçalves
  et al., CHI 2021](https://arxiv.org/abs/2101.05703)).
- Harris, Hancock, and Scott hypothesise that well-designed asymmetric mechanics
  improve engagement. They "anticipate that poorly designed or excessive
  interdependence between players can be frustrating" ([Harris et
  al.](https://markhancock.ca/pmwiki/uploads/Publications/p417-harris.pdf)).
- Harris' thesis names "pace osmosis": a player must adapt to the pace of the
  partner. It "appears to be an inherent frustration of asymmetric cooperative
  games". The necessity between roles has the most direct effect on it ([Harris,
  2019](https://dspacemainprd01.lib.uwaterloo.ca/server/api/core/bitstreams/d8f8c5f8-8477-4596-92d8-7244ccae3879/content)).
- "Players enjoy feeling needed." Individual players should work on "a smaller
  scale objective which pushes the larger whole forward" ([Game Developer:
  Designing cooperative
  gameplay](https://www.gamedeveloper.com/design/designing-cooperative-gameplay-experiences)).
- The "bot test": "If one player vanished and an average bot took over, the
  mission would still feel basically the same." Then the objectives do not make
  players depend on each other
  ([MultiplayGuide](https://multiplayguide.com/blog/multiplayer-coop-objectives-force-negotiation/)).

**Use in IOSS**

- The permission levels are the different abilities: read, write, triage, and
  maintain.
- Run the bot test for each role. The Triager role is the weakest one in Acts 3
  and 4.
- Keep 1 shared checkpoint and 1 personal checkpoint for each role. The current
  file does this.
- Less necessity between roles means less waiting. A bot can play a role when a
  player is slow.

## 6 · Rounds and playbooks: an existing GitHub game

**What exists**

- The *Open-Source Collaboration Game* runs on GitHub. Students "simulate a
  small Open-Source community that updates the documentation for an example
  project" ([GitHub
  repository](https://github.com/fs-ise/open-source-collaboration-game/tree/main);
  [DOI](https://doi.org/10.5281/zenodo.13323591)).
- There are 2 maintainers and up to 7 contributor teams of 1–3 students.
- The game runs in rounds. Maintainer rounds and contributor rounds alternate:
  1. Maintainers create the project and ask for contributions (playbook M1).
  2. Each contributor team works on its issue (playbooks C1–C7).
  3. Maintainers review the contributions and assign them to issues (playbook
     M2).
  4. Contributors update `nav_order` and add links. Group 7 has a separate
     playbook.
  5. Maintainers conclude the session (playbook M3).
  6. Clean-up: all players take notes on the changes and the workflow.
- Contributors fork the repository
  ([contribute-to-docs.md](https://github.com/fs-ise/open-source-collaboration-game/blob/main/contribute-to-docs.md)).
- The maintainers decline an out-of-scope pull request and add the label
  `wontfix` ([playbook
  M2](https://github.com/fs-ise/open-source-collaboration-game/blob/main/playbook-M2.md)).
  The declined team then develops on its own fork ([playbook
  C7-r2](https://github.com/fs-ise/open-source-collaboration-game/blob/main/playbook-C7-r2.md)).
- The maintainers try the 3 merge types: merge commit, rebase, and squash
  ([playbook
  M3](https://github.com/fs-ise/open-source-collaboration-game/blob/main/playbook-M3.md)).
- Students practise collaboration "without the need for local setup or SSH
  connection" ([Wagner & Thurner, 2025](https://doi.org/10.62273/BTKM5634)).
- OSSDoorway guides students through quests. 29 students filled in a
  self-efficacy questionnaire before and after use ([Santos et al.,
  2025](https://arxiv.org/abs/2502.07986)). A survey of 115 students rates game
  elements for learning the OSS contribution process ([Santos et al.,
  2024](https://arxiv.org/abs/2407.04674)).

**Use in IOSS**

- In rounds, all players of 1 role act at the same time.
- A playbook for each role and round is the same idea as a quest issue for each
  role and act.
- The IOSS scenario adds features that we did not find in the playbooks: local
  Git, CI tests, a planned merge conflict, triage labels, and a release.

## 7 · Learning mechanics and game mechanics

- The LM-GM model "supports SG analysis and design by allowing reflection on the
  various pedagogical and game elements in a SG". It includes lists of
  pre-defined learning mechanics and game mechanics. The authors state that it
  "is not a formulaic means to design SGs" ([Lim et
  al.](https://seriousgamessociety.org/wp-content/uploads/2016/09/lmgm_framework.pdf);
  [Arnab et al., 2015](https://radar.gsa.ac.uk/3824/)).
- **Use in IOSS:** map each task ID to 1 learning mechanic and 1 game mechanic
  from the LM-GM lists.

---

## Recommendations

1. Add a dependency chart with 1 milestone at the end of each act. The draft is
   in section 3.
2. Add the fields of section 1 to each quest issue: prerequisites, terminal
   states, and the forge event for each tick box.
3. Add an estimated time to each act.
4. Decide between continuous play and rounds.
5. Run the bot test for each role. Give the weak roles more work, or merge them.
