---
name: reply-bot-review
description: Reply to a review comment that a bot reviewer (e.g. CodeRabbit) left on the user's pull request. Use before replying to a bot's review comment.
---

# Reply to a bot review

Reply only to bot reviewers. Leave replies to human reviewers to the user. Write each reply in the
language of the comment it replies to.

## Reporting a fix

Reply with one short line saying it is fixed. Unless the fix was force-pushed, add its commit
hash.

## Not addressing a valid comment

When the comment is valid but you will not address it (e.g. out of scope), reply saying so.

## Resolving

Do not resolve the thread; the reviewer bot resolves it.

## Pushing back on an incorrect comment

Do not flatly assert it is wrong. State your premise in one sentence, back it with concrete
evidence (files, code, behavior), and lead the reviewer to notice the mistake with questions
("Isn't it the case that ...?"). Close by leaving the judgment to them ("Is this finding
valid?") to prompt resolving it as invalid. Verify the finding itself rigorously against real
data/behavior; only the delivery is question-form.
