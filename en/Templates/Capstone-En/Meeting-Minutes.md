---
type: note
privacy: private
id: <% tp.user.uuid7() %>
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - template
created: <% tp.date.now("YYYY-MM-DD") %>
summary: "Template for weekly meeting minutes."
---

## Meeting {YYYY-MM-DD}, week {n}

Present: {names}. Absent: {names and reason}.

### What we finished since the last meeting
- {item} (#{issue})

### Blockers
- {blocker}: {who solves it} before {when}

### Decisions
- DR-{n}: {title}

### New tasks
| Task | Owner | Due |
| :--- | :--- | :--- |
