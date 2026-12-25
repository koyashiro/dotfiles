---
name: create-review-workspace
description: Create a herdr workspace with the pull request's head checked out, and start an agent there that assists the user's own review of the pull request. Use when given a pull request URL to review.
---

# Create a review workspace

The agent assists the user's review; it does not review the pull request on its own.

## Steps

1. From `https://github.com/<owner>/<repo>/pull/<number>`, use `~/github.com/<owner>/<repo>` as
   `<repo-root>`. If it does not exist, stop and ask.
2. `<head>` is `headRefName` of `gh pr view <url> --json headRefName`. If
   `<repo-root>/.worktrees/<head>` already exists, stop and ask, unless it is this pull
   request's review worktree; then open it and skip to step 5.
3. `git -C <repo-root> fetch origin pull/<number>/head`, then
   `git -C <repo-root> worktree add --detach <repo-root>/.worktrees/<head> FETCH_HEAD`.
   Check first that `origin` points to `<owner>/<repo>`; if not, stop and ask.
4. `herdr worktree open --cwd <repo-root> --path <repo-root>/.worktrees/<head> --label review-<number> --no-focus`
5. `herdr agent start <name> --kind claude --pane <root-pane-id> -- --model opus`, then
   `herdr agent prompt <name> "<instructions>"`.

- The worktree is detached so that no local branch is left to clean up, and so that pull
  requests from forks work.
- `<root-pane-id>` is `.result.root_pane.pane_id` of the open output. `<name>` must be unique
  and match `[a-z][a-z0-9_-]{0,31}`.
- `<instructions>` include the pull request URL and tell the agent to:
  - summarize the pull request's purpose, changes, and points worth checking, then wait for
    the user's questions;
  - only answer the user's questions and consult with them; never post reviews or comments,
    push, or change the pull request.
