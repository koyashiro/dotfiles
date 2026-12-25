---
name: create-workspace
description: Create a branch with its own linked git worktree and herdr workspace, start an agent there, and hand over the requirements. Use when given an issue link to work on, or when asked to create a workspace for a task with no issue (e.g. investigation).
---

# Create a workspace

Create the branch's worktree and workspace, start Claude there, and hand over the requirements
instead of working on it yourself. If you are already in that branch's worktree, work there.

## Branch name

- With issues: `<prefix>/<issue-numbers>-<summary>`. One branch may cover multiple issues; join
  their numbers with `-` in ascending order (e.g. `36357-36358`).
- Without an issue: `chore/<summary>`.
- `<summary>`: short English kebab-case, translating/summarizing the issue title or task.
  Examples: `feature/1234-add-pagination` (single),
  `fix/36357-36358-point-event-lifecycle-validation` (multiple).
- `<prefix>`: choose by issue type (bug fixes → `fix/`, feature work → `feat/` or `feature/`,
  whichever the repository's existing branches use). Judge by the label/type, and when unsure
  of either, ask.

## Steps

1. `herdr worktree create --cwd <repo-root> --branch <branch> --base <default-branch> --path <repo-root>/.worktrees/<branch> --label <summary> --no-focus`
2. `herdr agent start <name> --kind claude --pane <root-pane-id> -- --model opus`
3. `herdr agent prompt <name> "<requirements>"`

- `<default-branch>` is the output of `git symbolic-ref --short refs/remotes/origin/HEAD`
  without the `origin/` prefix.
- `<root-pane-id>` is `.result.root_pane.pane_id` of the create output. `<name>` must be unique
  and match `[a-z][a-z0-9_-]{0,31}`.
- `<summary>` in `--label` is the same `<summary>` as in the branch name, without the issue
  numbers.
- In `<requirements>`, include the issue link, if any, and the user's instruction verbatim,
  state that the user has approved starting the work, and mark anything the user did not state
  as your own inference.
- Outside herdr (`HERDR_ENV` is not `1`):
  `git worktree add -b <branch> <repo-root>/.worktrees/<branch> <default-branch>`, and work
  there yourself.
