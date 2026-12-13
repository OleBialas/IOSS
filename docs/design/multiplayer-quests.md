# Multiplayer quests: "From bug to release"

This file has 1 quest issue for each role in the multiplayer scenario. The
sandbox opens each quest as an issue for the player of that role.

The numbers in brackets are task numbers:

- `C12` is task 12 in [contributor.md](../content/contributor.md).
- `M12` is task 12 in [maintainer.md](../content/maintainer.md).

## The scenario

- **Project:** tinystats (R4).
- **Players:** 4. Each contributor reports 1 issue. Then each contributor fixes
  the issue of the other contributor.
- **Seeded bug (R10):** `mean(c(1, NA, 3), na.rm = TRUE)` returns `NA`.
- **Seeded docs gap:** the help page of `mean()` does not describe `na.rm`.
- **Issue numbers:**
  - Contributor B reports the bug as #12. Contributor A fixes it.
  - Contributor A reports the docs gap as #13. Contributor B fixes it.
- **Merge conflict:** both fixes change `R/mean.R`.
- **Seeded fixes (I7):** the fixes for #8 and #10 are merged since 0.3.0.
- **Shared goal:** merged fixes for #12 and #13. Then a release with all 4
  fixes.

| Role | Permission | Reports | Fixes | Waits for |
| :-- | :-- | :-- | :-- | :-- |
| Contributor A | read (fork) | #13 | #12 | Reviewer |
| Contributor B | write | #12 | #13 | Reviewer |
| Reviewer | write | – | – | Contributors |
| Triager and release manager | maintain | – | – | Contributors, Reviewer |

## Interactions

A solid arrow is an action of a player. A dashed arrow is an answer or an
automatic event. The "Forge" column is CI and the automatic close of an issue.

```mermaid
sequenceDiagram
  autonumber
  participant B as Contributor B
  participant A as Contributor A
  participant RV as Reviewer
  participant T as Triager and release manager
  participant F as Forge

  rect rgba(100, 150, 255, 0.12)
  Note over B,F: 1 · Report
  B->>RV: opens #12 (bug)
  A->>RV: opens #13 (docs gap)
  RV-->>B: replies and asks for an example
  RV-->>A: replies
  B->>RV: adds a minimal example
  end

  rect rgba(255, 180, 80, 0.12)
  Note over B,F: 2 · Triage
  T->>B: labels #12 "bug" and "confirmed"
  T->>A: labels #13 "docs" and "good first issue"
  T->>T: creates milestone 0.3.1 with #8, #10, #12, #13
  end

  rect rgba(120, 200, 120, 0.12)
  Note over B,F: 3 · Claim
  A->>B: claims #12
  B-->>A: thanks A
  B->>A: claims #13
  A-->>B: thanks B
  RV->>A: assigns #12
  RV->>B: assigns #13
  end

  rect rgba(200, 120, 200, 0.12)
  Note over B,F: 4 · Fix
  B->>F: opens a pull request with "Closes #13"
  A->>F: opens a pull request from the fork with "Closes #12"
  F-->>A: CI fails (style)
  RV->>F: reviews and merges the pull request of B
  F-->>B: closes #13
  F-->>A: merge conflict in R/mean.R
  end

  rect rgba(100, 150, 255, 0.12)
  Note over B,F: 5 · Review
  B->>A: peer review with 1 line comment
  RV->>A: suggests a change and requests changes
  A->>F: runs pre-commit, rebases, resolves the conflict
  F-->>A: CI passes
  A->>RV: answers and requests a new review
  RV->>A: approves, merges, and thanks A
  F-->>B: closes #12
  end

  rect rgba(255, 180, 80, 0.12)
  Note over B,F: 6 · Release
  T->>F: updates NEWS.md and CITATION.cff, tags v0.3.1
  T-->>B: announces 0.3.1 in a pinned issue
  T-->>A: announces 0.3.1 in a pinned issue
  end
```

---

## Quest 1 · Contributor A (outside contributor)

**Title:** `[Quest] Contributor A: report a docs gap and fix a bug from your
fork`

**Permission:** read. You work in a fork.

**Goal:** You report an issue that the team can act on. You get a fix merged
from a fork, through a review, and a merge conflict.

### Report the docs gap

- [ ] Read `CONTRIBUTING.md`. (C11)
- [ ] Open the help page of `mean()`. Look for the description of `na.rm`.
- [ ] Search the open and closed issues for the gap. (C15)
- [ ] Open a new issue with the docs template. (C16)
- [ ] Write a short and specific title.
- [ ] Watch the issue so that you get the replies. (C45)
- [ ] Answer each question of the Reviewer in the issue.

### Claim a bug

- [ ] Find out how the project wants you to claim an issue. (C55)
- [ ] Comment on #12 that you want to work on it. (C1)
- [ ] Wait until the Reviewer assigns #12 to you.
- [ ] Thank Contributor B when Contributor B claims your issue #13.

### Set up

- [ ] Fork the repository. Clone your fork. (C7)
- [ ] Add the original repository as the `upstream` remote. (C58)
- [ ] Run the tests before you change anything. (C57)

### Fix

- [ ] Reproduce the bug on your machine. (C63)
- [ ] Copy the definition of done from #12 into your notes. (C62)
- [ ] Create a branch from the latest `upstream/main`. (C64)
- [ ] Write a test that fails because of the bug.
- [ ] Fix the bug. Run the test again.
- [ ] Make small commits. Use the commit message convention. (C21, C65)
- [ ] Add a release note to `NEWS.md`. (C73)

### Open the pull request

- [ ] Push the branch to your fork.
- [ ] Open a pull request. Check that the target is `upstream/main`. (C29)
- [ ] Write a clear title and description. (C30)
- [ ] Write `Closes #12` in the description. (C31)

### Fix CI and the conflict

- [ ] Read the CI log. Fix the failing check. (C34)
- [ ] Run the pre-commit hooks before your next commit. (C28)
- [ ] Sync your fork with `upstream/main`. (C26)
- [ ] Rebase your branch on `upstream/main`. (C66)
- [ ] Resolve the merge conflict with the change of Contributor B. (C23)

### Answer the review

- [ ] Answer each review comment. (C37)
- [ ] Accept the suggested change. (C39)
- [ ] Push your fixes to the same branch. (C38)
- [ ] Request a review again. (C71)

### Checkpoint

- [ ] #13 has a type label and a minimal description of the gap.
- [ ] Your thank-you comment in #13 is after the claim of Contributor B.
- [ ] Your pull request is merged. It closed #12.
- [ ] The merged change contains a test and a release note.

---

## Quest 2 · Contributor B (team member)

**Title:** `[Quest] Contributor B: report a bug, fix the docs, and review a
peer`

**Permission:** write

**Goal:** You report a bug that the team can fix. You work in the shared
repository next to another contributor. You review the work of a peer.

### Join

- [ ] Accept the invitation to the repository. (C5)
- [ ] Clone the repository.

### Report the bug

- [ ] Use `mean()` with `na.rm = TRUE` on a vector that contains `NA`.
- [ ] Search the open and closed issues for the bug. (C15)
- [ ] Open a new issue with the bug template. (C16)
- [ ] Write what you expected and what happened.
- [ ] Add your R version and the tinystats version.
- [ ] Watch the issue so that you get the replies. (C45)
- [ ] Answer each question of the Reviewer in the issue.
- [ ] Add a minimal example that reproduces the bug.

### Claim the docs gap

- [ ] Comment on #13 that you want to work on it. (C1)
- [ ] Wait until the Reviewer assigns #13 to you.
- [ ] Thank Contributor A when Contributor A claims your issue #12.

### Work

- [ ] Read the recent commits and open pull requests. (C24)
- [ ] Create a branch for #13. (C20)
- [ ] Describe `na.rm` in the docs in `R/mean.R`.
- [ ] Pull before you push. (C22)
- [ ] Push the branch.
- [ ] Open a pull request with `Closes #13`. (C29, C31)

### Review a peer

- [ ] Wait until your pull request is merged.
- [ ] Open the pull request of Contributor A.
- [ ] Comment on 1 line of the pull request. (C43)
- [ ] Submit your review with a kind and specific comment. (C42)

### Checkpoint

- [ ] #12 contains a minimal example.
- [ ] Your thank-you comment in #12 is after the claim of Contributor A.
- [ ] Your pull request is merged before the pull request of Contributor A. It
  closed #13.
- [ ] Your review is on the pull request of Contributor A.

---

## Quest 3 · Reviewer

**Title:** `[Quest] Reviewer: answer the issues, assign them, and merge the
fixes`

**Permission:** write

**Goal:** You keep issues and pull requests moving. The contributors want to
come back.

### Answer the issues

- [ ] Reply to #12 and #13 quickly, also when you cannot act yet. (M4)
- [ ] Ask the reporter for missing details. Tag the reporter with `@`. (M17)
- [ ] Decide if each issue fits the scope of the project. (M7)

### Assign the issues

- [ ] Wait for a claim on each issue.
- [ ] Assign #12 to Contributor A. (M47)
- [ ] Assign #13 to Contributor B. (M47)

### Merge Contributor B first

- [ ] Review the pull request of Contributor B against the checklist. (M56)
- [ ] Check that CI passes. (M6)
- [ ] Merge the pull request of Contributor B. (M61)

### Review Contributor A

- [ ] Check out the pull request of Contributor A locally. (M57)
- [ ] Run the new test. Check that it fails without the fix.
- [ ] Comment on the line that needs a change. (M54)
- [ ] Use "suggest changes" for 1 small fix. (M23)
- [ ] Finish the review with "Request changes". (M55)
- [ ] Criticise the work, not the person. (M100)

### Finish

- [ ] Check the new commits after the answer of Contributor A.
- [ ] Check that CI passes and that the conflict is resolved. (M6)
- [ ] Approve the pull request. (M55)
- [ ] Choose the merge method. Explain your choice in a comment. (M60)
- [ ] Merge the pull request. (M61)
- [ ] Thank Contributor A for the specific work in the merge comment. (M101)
- [ ] Check that `Closes #12` closed the issue. (M66)

### Checkpoint

- [ ] #12 and #13 each have a reply from you before the claim.
- [ ] #12 and #13 each have an assignee.
- [ ] Both pull requests are merged. #12 and #13 are closed.
- [ ] The review of Contributor A has at least 1 line comment and 1 suggestion.

### Side quests

- [ ] Decline the seeded out-of-scope pull request politely. (M8)

---

## Quest 4 · Triager and release manager

**Title:** `[Quest] Triager and release manager: sort the issues and release
tinystats 0.3.1`

**Permission:** maintain

**Goal:** You keep the issue list clear. You publish a new version that users
can trust.

### Triage

- [ ] Open the list of new issues. (M52)
- [ ] Search for a duplicate of #12 and #13. (M38)
- [ ] Edit each title so that it is short and specific. (M41)
- [ ] Add the label "bug" to #12. Add the label "docs" to #13. (M1)
- [ ] Add a status label, for example "needs info". (M15)
- [ ] Reproduce the bug in #12. (M39)
- [ ] Write a definition of done in #12 and #13. (M40)
- [ ] Change the status label to "confirmed".
- [ ] Add the label "good first issue" to #13. (M43)
- [ ] Link #12 and #13 with `#<number>`. (M16)

### Plan the release

- [ ] Create the milestone 0.3.1. (M46)
- [ ] Add the closed issues #8 and #10 to the milestone.
- [ ] Add #12 and #13 to the milestone.
- [ ] Mark #12 as a release blocker. (M53)

### Prepare the release

- [ ] Wait until the milestone has no open issues.
- [ ] Read the merged changes since 0.3.0.
- [ ] Decide if the changes are enough for a release. Write your reason in the
  milestone.
- [ ] Choose the version number. Explain why it is a patch. (M83)
- [ ] Update `NEWS.md` for 0.3.1. (M84)
- [ ] Update the version and the date in `CITATION.cff`. (M164)

### Publish the release

- [ ] Tag the release `v0.3.1`. (M85)
- [ ] Copy the changelog into the release notes. (M85)
- [ ] Archive the release in the Zenodo substitute. (M163)
- [ ] Announce the release in a pinned issue. (M86)
- [ ] Close the milestone.

### Checkpoint

- [ ] #12 and #13 each have a type label, a status label, and a definition of
  done.
- [ ] The tag `v0.3.1` exists.
- [ ] `NEWS.md` and `CITATION.cff` show 0.3.1.
- [ ] The release notes mention #8, #10, #12 and #13.

### Side quests

- [ ] Close the seeded duplicate. Link the original. (M38)
- [ ] Handle the seeded spam issue. (M20)
- [ ] Mark the seeded stale issue as stale. (M51)

---

## Shared checkpoint

- [ ] Each contributor reported 1 issue and fixed the issue of the other
  contributor.
- [ ] Both merges closed their issues automatically.
- [ ] Release 0.3.1 contains all 4 fixes of the milestone.
