---
type: note
privacy: private
id: <% tp.user.uuid7() %>
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - template
created: <% tp.date.now("YYYY-MM-DD") %>
summary: "Team agreement with numbers."
---

## Team agreement for {team name}

Date: {YYYY-MM-DD}. Members: {names}. Track: {Basic | Standard | Advanced}.

### Time and communication
- Each member works at least {15} hours a week (in reduced periods: {9}).
- Reply to team messages within {12} hours on study days.
- Written stand-up every day before {10 PM}.
- Weekly meeting on {Sunday} at {8 PM}. Report an absence {24} hours before.

### Work
- Each member opens at least {2} PRs a week from week 5.
- Review a PR within {24} hours of the request.
- No merge without a review from a second member.
- AI policy: {decision D-14}.

### Decisions
- Decisions by {consensus; if that fails: majority}.
- Every decision is recorded in the decision log.

### If there is a conflict or a member falls short
1. Talk directly with the member within {48} hours.
2. If it happens again: discuss it in the weekly meeting and write it in the minutes.
3. If it happens a third time: tell the mentor.

### If a member is absent or leaves
- Their area moves to its second reviewer (D-12).
- We drop a track or cut features following "What to cut first".

Signatures: {each member writes their name and the date}
