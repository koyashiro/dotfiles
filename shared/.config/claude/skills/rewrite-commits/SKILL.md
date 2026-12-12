---
name: rewrite-commits
description: Rewrite existing git commits (amend, rebase) while keeping their dates consistent. Use before rewriting existing commits.
---

# Rewrite commits

- Rewrite only commits on a work branch that has not been merged into the default branch.
- Also reset AuthorDate to the current time so that it matches CommitDate:
  `git commit --amend --no-edit --date="$(date -R)"`, `git rebase --ignore-date <base>`.
