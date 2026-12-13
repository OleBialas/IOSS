# Welcome to the sandbox

This codespace runs a small Forgejo server with the `tinystats` repository.
Forgejo works like GitHub. You can try your first contribution here. Nothing
that you do here can break a real project.

## 1. Get your login

The file `LOGIN.md` in this folder contains the Forgejo link for the browser
and two logins. Each login plays a different role:

- **contributor** has write access. You clone the repository directly.
- **newcomer** has read access only. You fork the repository first, as on
  GitHub when you are not a member of the project.

Each new terminal also shows this login. To open a terminal, select
**Terminal → New Terminal**.

## 2. Open your quest

1. Open the Forgejo link from `LOGIN.md` in the browser.
2. Log in with your user name and password.
3. In `tinystats/tinystats`, open the issue **Quest: your first contribution**.

The quest tells you what to do next.

The quest follows only **newcomer**. As **contributor**, you can practise, but
the bot ticks no tasks.

## 3. Clone or fork tinystats

As **contributor**:

1. In Forgejo, open `tinystats/tinystats`.
2. Select **HTTPS**. Copy the clone URL.
3. In the terminal, run `git clone <URL>`.

As **newcomer**:

1. In Forgejo, open `tinystats/tinystats`. Select **Fork**.
2. In your fork `newcomer/tinystats`, copy the **HTTPS** clone URL.
3. In the terminal, run `git clone <URL of your fork>`.
4. Copy the clone URL of `tinystats/tinystats`. Add it as `upstream`:
   `git remote add upstream <URL>`.

## 4. Open tinystats in VS Code

Run:

```bash
cd tinystats
code -r .
```

VS Code reloads with `tinystats` as the workspace. The status bar at the
bottom left then shows your current branch.

If the codespace restarts, it opens this folder again. Then run
`code -r tinystats` again.

## 5. Push your branch

```bash
git push -u origin <branch>
```

When git asks for a user name and a password, use your login from `LOGIN.md`.
As **newcomer**, push to your fork (`origin`), not to `upstream`.

The website has the same guide, with steps to stop and restart the codespace:
[Play in the browser](https://olebialas.github.io/IOSS/codespaces.html).
