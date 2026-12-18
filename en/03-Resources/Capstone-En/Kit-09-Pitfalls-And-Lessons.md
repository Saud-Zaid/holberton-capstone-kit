---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "Common mistakes in capstone projects and lessons from them: copying other teams, an absent member, demo accounts, the evidence index, user privacy, and different team sizes."
---


# Common mistakes and lessons

Back: [Start here](../../02-Areas/Capstone-En/Capstone-En.md).

## Do not copy another team

The Spotify model (squads and tribes) spread because companies copied it. Later, former employees wrote that it did not work for them the way it was described (Jeremiah Lee, "Spotify's Failed #SquadGoals", 2020). The lesson: a method that worked for another team will not always work for you. Take the defaults in this kit as a starting point, change them if they do not fit you, and record why.

## Recurring mistakes

| Mistake | Sign | Fix |
| :--- | :--- | :--- |
| Leaving deployment to the end | Week 8 and no link | Deploy from week 5 (walking skeleton) |
| Only one member knows the server | Everyone waits for them | Each member writes server and frontend code at least once |
| Huge PRs | A review takes two days | Under 400 lines (Q-SCM-5) |
| Frontend waits for the server | Frontend still empty in week 7 | Agree on OpenAPI first, mocks on the branch |
| Scope grows | New features in week 9 | "Out of scope" written down from week 2 |
| Secrets in the repository | An env file pushed | gitignore from day one + secret scanning |
| A banned tool by mistake | A ready-made auth library | The automated compliance check |
| Nobody outside the team tried the project | The assessor cannot run it | A reader from outside the team runs the README in week 10 |

## If a member is absent or leaves

1. Tell the mentor the same week.
2. The second reviewer of their area takes it over (D-12).
3. Drop a track or cut features following "If you fall behind" in [Week by week guide](./Kit-06-Week-By-Week.md).
4. Record a decision in the decision log: what changed and why.

## Team size

| Size | What changes |
| :-: | :--- |
| 2 | Basic track, one main feature, each member owns one side (frontend or server) and reviews the other |
| 3 | Merge the database with the server into one area |
| 4 | One area per member (the kit default) |
| 5 | The fifth member takes testing and quality, or splits the frontend; watch for overlapping tasks |

## Demo accounts and data

- Ready demo accounts for each role (user, admin). Their details go in the README **for the demo only**, and they open nothing sensitive.
- A command that resets the database to its demo state (reset + seed).
- A backup of the deployed database before the presentation, with a tested restore.
- A recorded video of the main path as a fallback plan.

## Evidence index for the assessor

A section in the README that links each deliverable to its evidence:

| Deliverable | Link |
| :--- | :--- |
| Charter | docs/charter.md |
| Figma | {link} |
| Architecture and ER diagrams | docs/architecture.md |
| OpenAPI | {link to the published page} |
| SCM and QA plans | docs/scm.md, docs/qa.md |
| Deployment | {link} |
| Test and coverage report | {CI link} |
| Task board | {link} |

## Privacy of test users

If you test with real users:

- Get their consent before the test, and tell them what you will record.
- Do not write their names in reports; use "User 1, 2...".
- Do not put their real data in the deployed database; use test accounts.
- [assumption: In Saudi Arabia, the Personal Data Protection Law (PDPL) applies to collecting personal data. We did not check how it applies to student projects. Ask the mentor.]

## Lessons from a previous team

[Cashmire](https://github.com/ClaymeCall/holbertonschool-cashmire) is a Holberton portfolio project (Django, DRF, PostgreSQL, and SvelteKit). It is public and has open issues. Its problems show what to put into the design early:

| What they faced (issue number) | What to do |
| :--- | :--- |
| Replacing mock APIs in the frontend with real endpoints came late (#92) | Mocks on the branch only until the endpoint is merged, and the main branch on the real API |
| CSRF origins setup was incomplete and blocked all edit actions from the deployed frontend (#130) | The authentication and origins decision in an ADR in week 4, and a test of it on the deployment in week 5 |
| Making sure migrations run from an empty database (#71), and health checks in compose (#69) | Part of the walking skeleton in week 5 |
| SQL injection and XSS holes and errors that leak internal details were fixed at the end of the project (#60, #61, #62) | A security list in the QA plan, and checks in CI from week 5 |
| Revealing whether an email exists at sign-up, and insecure default secret values (#145, #146) | Stories for negative cases in the design, and Q-SEC-2 and Q-SEC-3 |

Their docs folder is split into: api-design, erd, git-workflow, mvp-scope, decisions, specs. This split is a good start for your own documentation folder.

Add your own lessons here at the end of the project, for the teams after you.
