---
name: create-pr
description: Create a GitHub pull request with the user's conventions for its title, body, draft state, and base branch. Use before creating a pull request.
---

# Create a pull request

- Write a pull request title in the same form as a commit subject, e.g.
  `feat(scope): XXXにYYYを追加`.
- For a pull request body, use the repository's pull request template as is when there is one,
  keeping its comments, and fill in only the following. Add nothing else unless instructed.
  - Link the corresponding issue with `- closes <issue URL>`.
  - Summarize the change in one sentence: the issue title in past tense. In Japanese, change the
    trailing 「する」 to 「しました。」: 「XXXにYYYを追加しました。」.
  - Describe how the change was verified, matching what it is. When tests or CI cover it, say so
    (e.g. "Only removes unused code; covered by CI."). When unsure, ask.
- Create a pull request as a draft (`gh pr create --draft`) unless told otherwise.
- Base a pull request on the default branch. Use another base only when the user, after hearing
  the reason and how long that branch will live, explicitly approves a short-lived one. Do not
  stack pull requests or make one depend on another unless instructed; when stacking seems
  necessary, ask.
