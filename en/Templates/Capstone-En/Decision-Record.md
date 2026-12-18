---
type: note
privacy: private
id: <% tp.user.uuid7() %>
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - template
created: <% tp.date.now("YYYY-MM-DD") %>
summary: "Template for one team decision record."
---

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
