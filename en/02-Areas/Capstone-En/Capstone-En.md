---
type: area
status: active
tags:
  - area
  - capstone-en
created: 2026-12-19
summary: "Team kit for the Holberton capstone project: where to start, choosing a track by level, and how to copy and fill in the kit."
---


# Capstone Team Kit: Start Here

This kit is a guide for any Holberton team working on the capstone project (Portfolio Project) in Term 3: 12 weeks from choosing the idea to the final presentation. It does not pick an idea or technologies for you. It gives you options for each decision with a recommendation. You choose and record your choice.

## What is in the kit

| File | When to open it |
| :--- | :--- |
| [Glossary](../../03-Resources/Capstone-En/Kit-01-Glossary.md) | As soon as you see a term you do not know |
| [Holberton rules and compliance gate](../../03-Resources/Capstone-En/Kit-02-Holberton-Rules-And-Gate.md) | Week 1, and before any technical decision |
| [Standards by track](../../03-Resources/Capstone-En/Kit-03-Standards-By-Track.md) | Week 2, with the charter |
| [Decision menu](../../03-Resources/Capstone-En/Kit-04-Decision-Menu.md) | Weeks 1–4: each decision has a due date |
| [Decision record template](../../03-Resources/Capstone-En/Kit-05-Decision-Record-Template.md) | Every time you decide something |
| [Week-by-week guide](../../03-Resources/Capstone-En/Kit-06-Week-By-Week.md) | Every Sunday, before planning |
| [Design inputs](../../03-Resources/Capstone-En/Kit-07-Design-Inputs.md) | Weeks 3 and 4 |
| [Ready-made templates](../../03-Resources/Capstone-En/Kit-08-Templates.md) | When needed: team agreement, mentor questions, meeting minutes, weekly report |
| [Common pitfalls and lessons](../../03-Resources/Capstone-En/Kit-09-Pitfalls-And-Lessons.md) | Week 1, then whenever you fall behind |
| [Lessons from previous cohorts](../../03-Resources/Capstone-En/Kit-11-Cohort-Lessons.md) | Week 1, when you are stuck, and week 12 |
| [The kit inside Stratum](../../03-Resources/Capstone-En/Kit-10-Stratum-Layer.md) | If you use Stratum and an AI agent |

## Choose your track

Each member answers the five questions alone. Each "yes" is one point. **The team track = the points of the lowest-scoring member.**

1. Have you built an app with login, a database and a user interface, from start to finish?
2. Have you written automated tests (unit tests) and worked with CI?
3. Have you deployed an app to a public URL?
4. Have you worked before with branches, pull requests and code review with more than one person?
5. Have you designed a database with more than five related tables?

| Points | Track | What it means |
| :-: | :--- | :--- |
| 0–1 | **Basic** | You follow the Holberton rules and the minimum standards, and you take the recommendation for each decision without a long comparison |
| 2–3 | **Standard** | Basic + tests, CI and stronger documentation; you compare options only for the big decisions |
| 4–5 | **Advanced** | Standard + full traceability, automated compliance checks, performance and accessibility; you can replace any recommendation with a decision record |

### The exact differences between the tracks

All three tracks are **the same project with the same program rules**. The difference is in the depth of quality and how many options you compare:

| Aspect | Basic | Standard | Advanced |
| :--- | :--- | :--- | :--- |
| Compliance gate | Full | Full | Full |
| Tests | unit for business rules, 60% coverage | + integration for each endpoint, E2E for the main flow, 75% | + 90%, and a load test |
| CI | Runs the tests | + check for banned tools, and OpenAPI matching | + automatic deploy |
| Environments | One deployment | staging + production + database backup | Same |
| Traceability | Story ↔ task | Story ↔ Figma ↔ endpoint ↔ test ↔ task | Same |
| Decisions | You take the recommendation | You compare the big decisions with an ADR | You can replace any recommendation with a decision record |
| User interface | One language | Structure that supports translation | Two languages with RTL |

Details for each standard are in [Standards by track](../../03-Resources/Capstone-En/Kit-03-Standards-By-Track.md).

The track can change: start with the lower one, and move up after week 6 if you are ahead of schedule. **A team with mixed levels** takes the track of its lowest-scoring member (as above), and splits the hard tasks into pairs (an experienced member with a new member). The idea comes from learning research: detailed guidance helps beginners and weighs down experts ([Expertise reversal effect](https://link.springer.com/article/10.1007/s11251-009-9102-0)). The "good, better, best" goals in the CS50 final project follow the same idea ([CS50](https://cs50.harvard.edu/college/2019/fall/project/)).

## First week: five steps

1. **Read** [Common pitfalls](../../03-Resources/Capstone-En/Kit-09-Pitfalls-And-Lessons.md) (ten minutes).
2. **Choose the track** from the table above.
3. **Set up a communication channel** for the team (decision D-02 in the [Decision menu](../../03-Resources/Capstone-En/Kit-04-Decision-Menu.md)).
4. **Write the team agreement** from the [Templates](../../03-Resources/Capstone-En/Kit-08-Templates.md), and decide in it: who decides, how fast we reply, and what we do if someone falls behind.
5. **Prepare the mentor questions** from the ready-made question list in the templates, and ask them in the first meeting.

## How to copy the kit for your team

1. Copy the whole folder into your team repository (a docs folder, for example) or any shared place you all open: Notion, the repository wiki, Google Docs, or Obsidian. The links are plain Markdown, so they work on GitHub and elsewhere.
2. The lines between `---` at the top of each file (frontmatter) belong to the place where the kit was written. Delete them if you do not need them.
3. Fill in these values once, at the top of the team agreement:

| Value | Example |
| :--- | :--- |
| Start date of week 1 | Sunday YYYY-MM-DD |
| First and last day of the study week | Sunday – Thursday |
| Holidays and seasons within the 12 weeks | Ramadan, Eid, exams |
| Number of team members and their names | 3 |
| Mentor name | {name} |
| Your version of the Holberton rules | Date of the official version you received |

The date of any week = start date of week 1 + 7 × (week number − 1) days. If there is a holiday week, the weeks after it shift by one week. Confirm with the mentor (decision D-17).

## What we know and what we assume

The kit is built on only two texts from the program: **the technical rules** and **the 12-week meeting plan** ([Rules](../../03-Resources/Capstone-En/Kit-02-Holberton-Rules-And-Gate.md)). Anything else (the grading rubric, how the mentor works, dates, holidays, the poster format) **we do not know**, and it is written in the kit as an [assumption] or as a question for the mentor. Do not treat it as a rule.

## Markers you will see in the kit

| Marker | Meaning |
| :--- | :--- |
| **[requirement]** | One of the Holberton rules. Not up for discussion |
| **[recommendation]** | The suggested option. You can replace it with a decision record |
| **[assumption]** | A number or judgment without a strong source. Confirm or replace it in the first two weeks |

## About the kit

- **Source:** written by a Holberton team (Term 3, December 2026) from the project rules as the team received them, and from research with sources cited in each file.
- **License (proposed):** text under CC BY 4.0, the common license for educational material ([choosealicense](https://choosealicense.com/licenses/cc-by-4.0/)). Code and code templates under MIT.
- **Before sharing it with other teams:** try it with 3–5 students from two teams at different levels. Ask them to prepare their first week from it, and fix whatever they get stuck on.
- **With Stratum:** the kit is designed as a layer on top of Stratum (a shared team vault with the code repository inside it), and it works without Stratum as plain Markdown ([The kit inside Stratum](../../03-Resources/Capstone-En/Kit-10-Stratum-Layer.md)).
- **Updates:** each term, the team that used the kit shares its lessons through [Lessons from previous cohorts](../../03-Resources/Capstone-En/Kit-11-Cohort-Lessons.md) and reports any free-tier limit that changed in the tools.
