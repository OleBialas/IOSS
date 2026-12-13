| # | **Category** | **Task**                                | **Note** | **Ref** |
| --|----------|-----------------------------------------|----------|-------- |
| 1 | Issues | Comment on an Issue in GitHub and saying that you want to work on this topic. | This prevents duplicated work. Check that an old issue is not already solved. | 5, 22 |
| 2 | Issues | Create a new Issue using the following template | | |
| 3 | Setup | Create a GitHub account. Turn on two-factor authentication. | GitHub requires 2FA. | 6, 21 |
| 4 | Setup | Create an SSH key. Add the public key to GitHub. | `ssh-keygen -t ed25519`. Test with `ssh -T git@github.com`. | 21, 22 |
| 5 | Setup | Accept an invitation as a collaborator. | Look in github.com/notifications or in your email. | 21 |
| 6 | Setup | Decide if you clone or fork the repository. | Clone if you have write access. Fork if you do not. | 22 |
| 7 | Setup | Fork a repository. Clone your fork. | Never push to the upstream repository. | 22 |
| 8 | Setup | Set the watch level of the repository. | "Participating and @mentions" limits the emails. | 20, 22 |
| 9 | Setup | Learn basic Markdown. | A heading starts with `#` and a space. | 6 |
| 10 | Orientation | Check the licence before you contribute. | Without a licence, the project is not open source. | 5 |
| 11 | Orientation | Read the README, `CONTRIBUTING.md` and `CODE_OF_CONDUCT.md`. | `CONTRIBUTING.md` says which contributions the project wants. | 5, 20, 23, 30, 35 |
| 12 | Orientation | Check that the project is active. | Recent commits, response times, the Insights tab. | 5, 6 |
| 13 | Orientation | Find a beginner-friendly issue. | Labels "good first issue" and "help wanted". Add `/contribute` to the repository URL. | 5, 20, 23, 24, 27, 30, 35 |
| 14 | Orientation | Start with a small change in a project that you use. | Docs, typo fixes, translations, and triage are contributions too. | 5, 23, 27, 35 |
| 15 | Issues | Search the issues before you open a new one. | If an issue exists, comment there. | 5, 20 |
| 16 | Issues | Report a bug with context. | What you did, how to reproduce it, what you expected. | 5 |
| 17 | Issues | Explain why a new feature helps the project. | | 5 |
| 18 | Issues | Discuss a large change before you start it. | Open an issue first. The Carpentries do not want a new episode without a discussion. | 20, 22, 25, 30, 35 |
| 19 | Issues | Ask a question that shows what you tried. | Search the docs and the README first. | 5 |
| 20 | Git workflow | Create a branch for your change. | Use 1 branch for each pull request. | 22, 23, 24, 30 |
| 21 | Git workflow | Make small commits with clear messages. | Small commits are easier to review. | 6, 21 |
| 22 | Git workflow | Pull before you push. | A rejected push ("fetch first") means that the remote has new work. | 21 |
| 23 | Git workflow | Resolve a merge conflict. | Keep the correct lines. Delete the markers `<<<<<<<`, `=======` and `>>>>>>>`. Then `git add` and `git commit`. | 21 |
| 24 | Git workflow | Check what others changed before you start. | `git fetch origin main`, then `git diff main origin/main`. | 21 |
| 25 | Git workflow | Fix a "permission denied" error when you push. | `git remote -v` must show your fork. Correct it with `git remote set-url`. | 22 |
| 26 | Git workflow | Keep your fork up to date with the upstream repository. | GitHub: "Sync fork". | 22 |
| 27 | Git workflow | Agree with your collaborators who works on which part. | This prevents more conflicts than any Git command. | 21 |
| 28 | Git workflow | Run the pre-commit hooks before you commit. | <https://pre-commit.com> | 22 |
| 29 | Pull request | Open a pull request from your branch. Check the target branch. | From a fork, the target is the default branch of the upstream repository. | 22, 23, 26 |
| 30 | Pull request | Write a clear title and description. | Reviewers check the target branch, the title, the description, the commits, and the changes. | 22, 30 |
| 31 | Pull request | Write `Closes #<number>` in the pull request. | `Fixes` and `Resolves` also work. | 5, 22 |
| 32 | Pull request | Open a draft pull request for unfinished work. | Nobody can merge a draft. You get feedback early. | 5, 22, 30 |
| 33 | Pull request | Run the tests. Follow the style of the project. | Add tests for new code. | 5, 24, 30, 35 |
| 34 | Pull request | Fix a failing CI check. | Click "Details" to see why the check failed. | 22 |
| 35 | Pull request | Add screenshots before and after a visual change. | | 5 |
| 36 | Pull request | Check AI-assisted work before you submit it. | You are responsible for the content. | 5 |
| 37 | Review | Answer each review comment quickly. | Ask for help if a requested change is not clear. | 5, 27 |
| 38 | Review | Push your fixes to the same branch. | The pull request updates itself. Do not open a new one. | 22, 30 |
| 39 | Review | Accept a suggested change. | "Commit suggestion" | 22 |
| 40 | Review | Follow up politely after one week without an answer. | Write in the same thread. @-mention the reviewer. Do not send a private email. | 5, 24, 30 |
| 41 | Review | Accept a rejection gracefully. | Ask for feedback. Do not argue. You can keep your work in a fork. | 5 |
| 42 | Review | Review and comment on the pull request of another person. | Be kind and constructive. | 20, 22, 26, 30 |
| 43 | Review | Comment on a line of a commit or a pull request. | | 21, 22 |
| 44 | Community | Keep the discussion public. | Contact the maintainers in private only about security or conduct. | 5 |
| 45 | Community | Watch your notifications after you submit. | Maintainers are often volunteers. Replies can be slow. | 20 |
| 46 | Community | Introduce yourself in the channel for newcomers. | The Carpentries: `#first-time-contributors` on Slack. | 20 |
| 47 | Community | Thank the maintainers. | Also when they do not accept your contribution. | 5 |
| 48 | Community | Respect the decisions of the community. | | 5 |
| 49 | Orientation | Check which skills the project needs. | Languages, tools, domain knowledge. FLOSScoach shows them in "Newcomer characteristics". | 34 |
| 50 | Orientation | Find the chat or the forum of the project. Ask there when you are stuck. | Outreachy: ask after about 2 hours without progress. | 23, 27, 34 |
| 51 | Orientation | Find a mentor. | "Difficulty to find a mentor" is a known barrier. Outreachy: ask the mentor for a first task. | 27, 29, 34, 35 |
| 52 | Orientation | Read the AI policy of the project before you contribute. | Some projects accept no AI-generated content, for example Creative Commons. | 28, 29, 30 |
| 53 | Orientation | Observe the communication of the project before you post. | Read the mailing list, the chat, and recent pull requests. | 28, 35 |
| 54 | Orientation | Research the project before you ask a question. | A bad question: "Can you tell me more about this project?" | 29 |
| 55 | Orientation | Find out how the project wants you to claim an issue. | Many projects want a comment (task C1). Creative Commons: do not ask; submit a pull request. Choose another issue if someone was active on it in the last 7 days. | 5, 30 |
| 56 | Orientation | Learn the labels for newcomers. | "good first issue", "help wanted", "first patch". NumPy uses "Sprintable". | 24, 27, 30 |
| 57 | Setup | Set up the development environment. Run the tests before you change anything. | Example: a Conda environment. The setup is a common barrier. | 23, 24, 35 |
| 58 | Setup | Add the original repository as the `upstream` remote. | `git remote add upstream <URL>`. `origin` is your fork. | 23, 24 |
| 59 | Codebase | Build the docs locally. | NumPy: `spin docs`. pyOpenSci: `nox -s docs`. | 24, 25 |
| 60 | Codebase | Make a few small changes to learn the code. |  | 35 |
| 61 | Codebase | Read the tests to see how the parts work together. |  | 35 |
| 62 | Codebase | Write down when the task is done before you start coding. |  | 35 |
| 63 | Codebase | Reproduce the issue before you fix it. |  | 23 |
| 64 | Git workflow | Create your branch from the latest `upstream/main`. | `git fetch upstream`, then `git checkout -b my-feature upstream/main`. | 24 |
| 65 | Git workflow | Use the commit message convention of the project. | NumPy: prefixes such as `BUG:`, `ENH:`, `DOC:`. | 24 |
| 66 | Git workflow | Rebase your branch on `upstream/main`. | Back up the branch first. `git rebase --abort` stops a bad rebase. | 24 |
| 67 | Git workflow | Never work on the `main` branch of your fork. |  | 25, 30 |
| 68 | Pull request | Fill in the pull request template. Tick the checklist. | Describe how you tested the change. | 30 |
| 69 | Pull request | Check the preview of the description. | Look for broken Markdown and links. | 30 |
| 70 | Pull request | Check "Files changed" for files that do not belong to the change. | Then mark the draft as ready for review. | 30 |
| 71 | Pull request | Request a review. Request it again after your changes. |  | 26, 30 |
| 72 | Pull request | Respect the limit of open pull requests. | NumPy: max. 2 open non-draft pull requests for non-maintainers. MediaWiki: fewer, better pull requests. | 24, 29 |
| 73 | Pull request | Add a release note for a change that users see. | NumPy: `doc/release/upcoming_changes`. | 24 |
| 74 | Pull request | Check the docs preview that CI builds. | pyOpenSci: CircleCI preview. | 25 |
| 75 | Pull request | Write to the mailing list before you add a new feature. | NumPy: for new features and API changes. | 24 |
| 76 | Pull request | Disclose AI help in the commit message. | MediaWiki: you must be able to explain any AI-written code. | 29 |
| 77 | Review | Assign yourself to a pull request that you review. | GitHub Skills, course "Review pull requests". | 26 |
| 78 | Review | Treat review comments as learning, not as criticism. | Expect several review rounds. | 27 |
| 79 | Community | Log your contributions. | Outreachy: add the links to your application. pyOpenSci: the all-contributors bot credits you. | 25, 27 |
| 80 | Community | Write a short weekly update. | Overview, results, problems, learnings, goals. | 29 |
| 81 | Community | Write a proposal for a larger project. | Read accepted proposals of earlier rounds. Proofread it. Submit it early. | 28, 29 |
| 82 | Community | Choose a project that fits your skills. | List your skills. Research 3–5 projects. Then choose 1–2. | 23, 28 |
| 83 | Community | Contribute at a steady pace. | Several contributions are better than one. | 27 |
| 84 | Team onboarding | Get access to the repositories and the compute resources. | Days 1–30. | 31, 32 |
| 85 | Team onboarding | Meet the team, the collaborators, and your supervisor. | Clarify the responsibilities and the priorities. | 31, 32 |
| 86 | Team onboarding | Find a buddy or a mentor. Set up regular meetings. | Shadow a colleague during the standard work. | 31, 32 |
| 87 | Team onboarding | Learn the communication tools of the team. | Chat, email, tickets. Find out which tool is for which question. | 32 |
| 88 | Team onboarding | Find the internal and the external documentation. |  | 32 |
| 89 | Team onboarding | Join the regular team meetings. Find the meeting notes. |  | 32 |
| 90 | Team onboarding | Find a pain point in a workflow where you can help. | Days 31–60. | 31 |
| 91 | Team onboarding | Own one deliverable. | Days 61–90: a feature, a tool, a workflow, or a service. | 31 |
| 92 | Team onboarding | Give a knowledge-sharing talk. | Days 61–90. | 31 |
| 93 | Team onboarding | Plan your learning. Set goals for the next 6–12 months. |  | 31, 32 |
| 94 | Team onboarding | Give feedback on the onboarding. |  | 31 |
| 95 | Team onboarding | Join the wider research software community. |  | 31, 32 |
| 96 | Codebase | Write a script that runs all steps from the raw data to the figures. |  | 33 |
| 97 | Team onboarding | Read "Good enough practices in scientific computing". | Wilson et al. (2017). | 33 |
