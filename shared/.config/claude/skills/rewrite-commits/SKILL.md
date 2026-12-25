---
name: rewrite-commits
description: Rewrite existing git commits (amend, rebase) while keeping their dates consistent. Use before rewriting existing commits.
---

# Rewrite commits

- Rewrite only commits on a work branch that has not been merged into the default branch.
- Keep AuthorDate and CommitDate equal:
  - Still the same commit (only the message is fixed, a missed change is added under the
    same message, or only the parent changes): keep the original dates.
    `GIT_COMMITTER_DATE="$(git log -1 --format=%aI)" git commit --amend`,
    `git rebase --committer-date-is-author-date <base>`.
  - A different commit (both the content and the message change): set both dates to the
    current time. `git commit --amend --date="$(date -R)"`.
