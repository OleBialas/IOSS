# Welcome to the sandbox

This codespace runs a small Forgejo server with the `tinystats` repository.
Forgejo works like GitHub. You can try your first contribution here. Nothing
that you do here can break a real project.

## 1. Get your login

The file `LOGIN.md` in this folder contains:

- the Forgejo link for the browser
- your user name and password
- the clone command

Each new terminal also shows this login. To open a terminal, select
**Terminal → New Terminal**.

## 2. Open your quest

1. Open the Forgejo link from `LOGIN.md` in the browser.
2. Log in with your user name and password.
3. In `tinystats/tinystats`, open the issue **Quest: your first contribution**.

The quest tells you what to do next.

## 3. Clone tinystats

In the terminal, run:

```bash
git clone http://localhost:3000/tinystats/tinystats.git
```

You can also copy the clone URL that Forgejo shows. Both URLs work.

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

When git asks for a password, VS Code cannot show the prompt. Push like this,
so that git asks in the terminal:

```bash
GIT_ASKPASS= git push -u origin <branch>
```

Type your user name and password from `LOGIN.md`.
