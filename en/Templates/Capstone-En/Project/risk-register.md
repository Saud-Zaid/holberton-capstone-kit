---
type: note
privacy: private
id: <% tp.user.uuid7() %>
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - template
created: <% tp.date.now("YYYY-MM-DD") %>
summary: "The project's risk register."
---

| No. | Risk | Likelihood | Impact | Prevention | Owner |
| :-: | :--- | :-: | :-: | :--- | :--- |
| R-01 | A member is absent or leaves | Medium | High | A second reviewer for each area; every member touches frontend and server | {name} |
| R-02 | A holiday period or Ramadan reduces hours | High | Medium | Do heavy work early; reduced-capacity plan (D-17) | {name} |
| R-03 | The free hosting plan changes or goes to sleep | Medium | Medium | A ready backup deployment; a video for the presentation | {name} |
| R-04 | A banned tool gets in by mistake | Low | Very high | Automated check in CI (Q-TRC-2) | {name} |
| R-05 | Scope grows | High | High | An "Out of scope" list and the "What to cut first" order | {name} |
