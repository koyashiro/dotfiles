---
name: remove-workspace
description: Clean up a branch's herdr workspace by removing its linked git worktree and the branch, after checking that its work is merged (for a review workspace, that the user has finished the review). Use when told to clean up (close) a branch's workspace.
---

# Remove a workspace

1. Confirm which workspace, worktree, and branch are meant; if that is ambiguous, list them and
   ask before removing anything.
2. Check that:
   1. the worktree has no uncommitted changes,
   2. the changes are merged into the default branch (`gh pr view <branch> --json state` shows
      `MERGED`, or `git branch -r --contains <branch>` includes `origin/<default-branch>`),
   3. for an investigation session, the investigation is complete.

   For a review workspace (a detached worktree created by `create-review-workspace`), instead
   of checks 2 and 3, check that the user has finished the review: it is finished when the
   user has approved the pull request (`gh pr view <url> --json reviews` has a review by the
   user's GitHub login with state `APPROVED`); otherwise, unless they have said so, ask.

   If any check fails, remove nothing; report which one and wait for instructions.
3. From the main worktree, not from the workspace being removed, remove its worktree and branch:
   `herdr worktree remove --workspace <ID>` (`open_workspace_id` in
   `herdr worktree list --cwd <repo-root>`), then `git branch -d <branch>`. A review workspace
   has no branch to delete; skip `git branch -d`.
4. If either refuses (dirty worktree, unmerged branch), report it and ask before using `--force`
   or `-D`; `-D` needs no asking once `gh pr view <branch> --json state` shows `MERGED`.
