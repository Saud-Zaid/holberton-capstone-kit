---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "A week-by-week guide to running the capstone project for each track, with the setup steps in week 5 and a first PR with git commands."
---


# Week-by-week guide

Back: [Start here](../../02-Areas/Capstone-En/Capstone-En.md). Official deliverables: [Rules](./Kit-02-Holberton-Rules-And-Gate.md).

For each week: **what you do**, **what changes by track**, and **a sign that you are behind**. The decisions mentioned (D-xx) are in the [Decision menu](./Kit-04-Decision-Menu.md).

## Week 1: The idea and the team

- Kickoff meeting: each member answers the five track questions in [Start here](../../02-Areas/Capstone-En/Capstone-En.md), and you pick the team's track.
- Write the team agreement ([template](./Kit-08-Templates.md)) and all of you sign it.
- Decide D-01, D-02, D-12, D-13 and D-14.
- At least 3 ideas, each in two lines: the problem, and who the user is. Pick one and record the reason.
- Send your first questions to the mentor ([templates](./Kit-08-Templates.md)).

**By track:** Basic: an idea with clear CRUD and one main feature. Advanced: an idea with an external integration or real time.

**Behind if:** the week ends with no idea chosen.

## Week 2: The charter

- The purpose, 2–3 SMART goals ([templates](./Kit-03-Standards-By-Track.md)), stakeholders, in and out of scope, risks.
- Risk register ([template](./Kit-08-Templates.md)): a member's absence, holiday periods, free plan limits.
- Decide D-03, D-04, D-05, D-06, D-11 and D-15.
- Create the repository and the task board (even if empty).

**Behind if:** "Out of scope" is empty. Every project has things you will say no to.

## Week 3: Design

- User stories in the form "As a... I want... so that..." with Given/When/Then acceptance criteria ([examples](./Kit-07-Design-Inputs.md)).
- Story map: arrange the stories in rows; the first row is the walking skeleton.
- Figma: start with the shared components (button, field, card) and their states (loading, empty, error), then the screens.
- C4 levels 1 and 2, and the ER diagram.
- Decide D-16.

**By track:** Basic: 8–12 stories, main flow screens only. Advanced: all screens and design tokens.

**Behind if:** there is no Figma screen for the main flow.

## Week 4: Technical documentation and the plan for the hard period

- A sequence diagram for the 2–3 most important flows.
- OpenAPI: at least the endpoints of the main flow.
- An SCM plan (branches, review, merge) and a QA plan (which tests, which track).
- An ADR for each of D-07, D-08, D-09 and D-10.
- **Capacity planning (D-17):** put official holidays, Ramadan and exams on the calendar. Calculate the available hours for each week and move the heavy work before the hard period.
- First compliance gate check: compare the chosen technologies with the forbidden list.

**Behind if:** there is no written technology decision.

## Week 5: Setup

The goal: every member runs the whole project on their machine, the project is deployed, and every member has a task. This is the walking skeleton: one endpoint that goes from the front end to the database and back, and is deployed. (The term is from Alistair Cockburn: walking skeleton.)

### Setup steps in order

1. **Repository:** folder structure per D-03, a README file, a gitignore file and an env.example file.
2. **Main branch protection** per D-04: Settings ← Rules ← Rulesets ← New branch ruleset; turn on "Require a pull request before merging" and "Block force pushes".
3. **Database:** docker compose for the database (D-10), the first migration, and a seed.
4. **Server:** a health endpoint that returns 200, and one endpoint that reads from the database.
5. **Front end:** one page that calls the endpoint and shows the result, with a loading state and an error state.
6. **CI:** GitHub Actions runs the tests on every PR (even if there is only one test).
7. **Deployment:** the server, front end and database on the hosting (D-09), and the URL in the README.
8. **Task board:** the minimum setup first: Status (Todo, In Progress, In Review, Done), Iteration and Assignee. The rest later.
9. **Connect GitHub with Discord:** in Discord: channel settings ← Integrations ← Webhooks ← copy the URL. In GitHub: Settings ← Webhooks ← Add webhook; paste the URL and add "/github" at its end, set the content type to application/json, and choose the events (Pull requests, Issues, Pushes). **The URL is a secret; do not put it in the repository.**
10. **First PR for each member** (steps below).

### First PR step by step

For each member, even if the change is one line in the README:

```bash
git switch main
git pull
git switch -c docs/7-add-my-name
# edit the file
git add README.md
git commit -m "docs: add my name to team list"
git push -u origin docs/7-add-my-name
```

Then in GitHub: Compare & pull request, and write "Closes #7" in the description (it closes issue number 7 automatically on merge). Ask another member for a review, and after approval, Merge. Last step:

```bash
git switch main
git pull
git branch -d docs/7-add-my-name
```

**By track:** Basic: steps 1–10 without staging. Standard: add staging (Q-OPS-3). Advanced: automatic deployment from the main branch.

**Behind if:** a member can't run the project on their machine by the end of the week. Stop everything until it works for them.

## Week 6: Authentication

- Sign up, log in, log out, and protect at least one endpoint per D-07.
- Tests for Q-SEC-1 and Q-SEC-3.
- The home page.

**Behind if:** the hashing is not tested.

## Weeks 7 and 8: The main feature

- Split the main feature into small stories, each story one or two PRs.
- Week 7: half of the stories merged and deployed. Week 8: all of them.
- The front end can start with mock data on its branch **until the real endpoint is merged**, and then the mocks are deleted. Merging into the main branch uses the real API only (C-14).

**Behind if:** week 7 ends with less than a third of the stories merged. Drop a secondary feature now.

## Week 9: Secondary features and integrations

- Secondary features by priority in the story map.
- External integrations (email, maps, test payments...).
- Start user testing (G3).

## Week 10: Quality and code freeze

- Unit and integration tests per your track.
- Finish user testing and fix the top 3 problems.
- The last compliance gate check.
- **Code freeze at the end of the week** [recommendation; not a program requirement]: after it, fixes only, because week 11 is for the poster and the presentation.

## Week 11: The poster and the presentation

- The poster, the slide presentation and the landing page. Ask the mentor which format is required.
- Demo accounts ready, a way to reset the data to its initial state, and a database backup.
- The README has links to all the evidence for the evaluator ([evidence index](./Kit-09-Pitfalls-And-Lessons.md)).

## Week 12: Final review

- Rehearse the presentation at least twice, once in front of someone from outside the team.
- A backup plan if the deployment goes down during the presentation: a recorded video of the main flow.
- Share your lessons with the next cohort ([Lessons from previous cohorts](./Kit-11-Cohort-Lessons.md)).

## If you fall behind: what to drop first

In this order:

1. Optional features.
2. The second language and RTL.
3. Advanced track standards, then Standard (drop one track).
4. Secondary features, one at a time.
5. **Never dropped:** the compliance gate, the main flow, authentication, deployment.
