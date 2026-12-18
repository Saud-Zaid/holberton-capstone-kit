---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "The team's decision record template: the options, the choice, the reason, who decided, and the condition that must stay true, in a simplified form of MADR."
---


# Decision record template

Back: [Start here](../../02-Areas/Capstone-En/Capstone-En.md). Ready-made options: [Decision menu](./Kit-04-Decision-Menu.md).

## Why we record decisions

After 6 weeks, nobody remembers why you chose something. The record answers: what the options were, who decided, and why. It also helps you in the final presentation and in interviews: "We chose X because...".

The format is simplified from MADR (Markdown Architectural Decision Records). Major technical decisions (such as D-07 and D-08) deserve a full ADR in the docs folder; for the rest, one line in the log is enough.

## Full template

Copy it for each important decision.

```markdown
### DR-{number}: {decision title}

- Date: {YYYY-MM-DD}
- Status: proposed | approved | pending on {mentor question or information} | replaced by DR-{number}
- From the decision menu: D-{number} (or: new decision)
- Options we studied:
  1. {option}: {advantage}, {drawback}
  2. {option}: {advantage}, {drawback}
- Decision: {chosen option}
- Reason: {one or two sentences; why this one and not another}
- Who decided: {the team unanimously | vote 3 to 1 | role owner: name | the mentor}
- Condition that must stay true: {for example: C-05 authentication written by us}
- Revisit if: {for example: the free plan changed, or the mentor answered differently}
```

## Short template

For small decisions, one line in a table:

| ID | Date | Decision | Chosen | Reason | Who decided | Status |
| :-: | :--- | :--- | :--- | :--- | :--- | :--- |
| DR-{n} | {date} | {title} | {option} | {short reason} | {who} | {status} |

## Filled example

```markdown
### DR-03: Branch naming

- Date: 2027-01-05
- Status: approved
- From the decision menu: D-05
- Options we studied:
  1. type/number-description: links the branch to the issue, longer
  2. name/description: shows the branch owner, does not link to the task
- Decision: type/number-description (such as feat/12-signup-api)
- Reason: we want every branch to lead to its task in GitHub Projects without searching
- Who decided: the team unanimously in the week 2 meeting
- Condition that must stay true: Q-SCM-3
- Revisit if: none
```

## Log rules

1. A decision is never deleted. If it changes, write a new decision and change the old one's status to "replaced by DR-{number}".
2. "Who decided" is required. If one person decided for the team, write it down.
3. A decision that breaks the compliance gate is not approved, whatever the reason.
4. A decision pending on the mentor states the default you will follow until the mentor replies.
