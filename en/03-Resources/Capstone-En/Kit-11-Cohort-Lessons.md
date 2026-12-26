---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "Lessons and advice from previous cohorts: what they faced, how they solved it, and how your team shares its own."
---


# Lessons from previous cohorts

Back: [Start here](../../02-Areas/Capstone-En/Capstone-En.md).

Problems that teams before you faced, how they solved them, and their advice. Read them in week 1, and come back when you are stuck.

## Lessons from Holberton teams

No lesson from a previous cohort has reached us yet. Yours can be the first.

## Share your lesson

In week 12, or as soon as you solve a problem worth telling:

1. Fill in the template below. One lesson per problem.
2. Send it with the [lesson form](https://github.com/Saud-Zaid/holberton-capstone-kit/issues/new?template=lesson.yml) in the kit repository. You need a GitHub account.

The form opens a **public** issue that anyone can read. Do not write the names of members, mentors or users, private links or keys, and do not blame anyone. The team name is optional and needs every member's consent. Accepted lessons are added to this file in the next release.

## Lesson template

```markdown
### {The problem in one line}

- Term and year: {example: Term 3, 2027}
- Project type and track: {web | mobile | ...}, {Basic | Standard | Advanced}
- When it showed up: week {n}
- What happened: {symptoms and effect}
- What we tried that did not work: {...}
- What solved it: {...}
- Our advice to the next team: {...}
```

## Lessons from a public project: Cashmire

[Cashmire](https://github.com/ClaymeCall/holbertonschool-cashmire) is a Holberton portfolio project (Django, DRF, PostgreSQL, and SvelteKit). It is public and has open issues. Its problems show what to put into the design early:

| What they faced (issue number) | What to do |
| :--- | :--- |
| Replacing mock APIs in the frontend with real endpoints came late (#92) | Mocks on the branch only until the endpoint is merged, and the main branch on the real API |
| CSRF origins setup was incomplete and blocked all edit actions from the deployed frontend (#130) | The authentication and origins decision in an ADR in week 4, and a test of it on the deployment in week 5 |
| Making sure migrations run from an empty database (#71), and health checks in compose (#69) | Part of the walking skeleton in week 5 |
| SQL injection holes and errors that leak internal details were fixed at the end of the project (#61, #62), and the XSS holes are still open (#60, as of 2026-12-26) | A security list in the QA plan, and checks in CI from week 5 |
| Revealing whether an email exists at sign-up, and insecure default secret values (#145, #146) | Stories for negative cases in the design, and Q-SEC-2 and Q-SEC-3 |

Their docs folder is split into: api-design, erd, git-workflow, mvp-scope, decisions, specs. This split is a good start for your own documentation folder.
