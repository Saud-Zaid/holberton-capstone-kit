---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "Quality standards for the capstone project split into three tracks (Basic, Standard, Advanced), with numeric limits and a way to measure each standard."
---


# Standards by track

Back: [Start here](../../02-Areas/Capstone-En/Capstone-En.md). Terms: [Glossary](./Kit-01-Glossary.md).

## How to read this file

- **The compliance gate** ([Rules](./Kit-02-Holberton-Rules-And-Gate.md)) applies to everyone, with no exceptions. This file sits on top of it.
- Each standard has a track: **Basic** is enough to pass with confidence. **Standard** is a project you can show in an interview. **Advanced** is for a team with experience and time.
- A higher track includes the ones below it. Standard = Basic + the Standard items.
- The numbers are **recommendations [recommendation]** taken from published sources (listed under each table). The team can change them, as long as it writes the reason in its decision log ([Decision template](./Kit-05-Decision-Record-Template.md)).
- **If you fall behind:** drop to a lower track. Do not drop the compliance gate.

## SMART goals (templates)

Week 2 asks for 2–3 SMART goals. These are templates you fill in with your idea. Replace the curly braces {}.

| ID | Template | Track |
| :-: | :--- | :-: |
| G1 | By the end of week {8}, the user can complete {the main flow} from the front end to the database on the staging environment, and at least one E2E test that covers it passes | Basic |
| G2 | By the end of week {10}, every endpoint is documented in OpenAPI and has at least one integration test that passes in CI | Standard |
| G3 | Before the code freeze (end of week {10}), {5} real users try the main flow, and at least {4} of them finish it without help | Standard |

**Alternative to G3 if you can't find users:** a hallway test: 5 students from other teams, 10 minutes each. [assumption: Nielsen says 5 users reveal most usability problems; the source is a practitioner article, not a peer-reviewed study.]

**Why user testing is in week 10, not 11:** week 11 is for the poster and the presentation. What you find in week 11, you won't have time to fix.

## Architecture

| ID | Standard | Track | How we measure |
| :-: | :--- | :-: | :--- |
| Q-ARC-1 | C4 diagram level 1 (context) and level 2 (containers) | Basic | Two files in docs, updated when the architecture changes |
| Q-ARC-2 | Separate layers: routes do not talk to the database directly | Basic | Code review in every PR |
| Q-ARC-3 | An architecture decision record (ADR) for each major technical decision | Standard | At least 3 ADRs by the end of week 4 |
| Q-ARC-4 | C4 diagram level 3 for the server | Advanced | A file in docs |

C4 levels 1–2 are enough in week 3. Level 3 comes after the code settles.

## Database

| ID | Standard | Track | How we measure |
| :-: | :--- | :-: | :--- |
| Q-DB-1 | Every table has a primary key, and relations use foreign keys | Basic | ER diagram |
| Q-DB-2 | Migrations build the database from scratch with one command | Basic | A new member runs them on their machine |
| Q-DB-3 | A seed fills in sample data and demo accounts | Standard | One command |
| Q-DB-4 | Indexes on the columns you search by | Advanced | EXPLAIN on the 3 slowest queries |
| Q-DB-5 | A backup of the deployed database | Standard | A backup with a tested restore before the final presentation |

## The API

| ID | Standard | Track | How we measure |
| :-: | :--- | :-: | :--- |
| Q-API-1 | Plural resource names, correct HTTP verbs, correct status codes | Basic | Review of the OpenAPI file |
| Q-API-2 | The OpenAPI file matches the code | Basic: manual every week; Standard: automatic check in CI | Standard: a tool that compares the file with the routes or generates it from the code |
| Q-API-3 | One error format (RFC 9457 or a simple fixed format) | Standard | All errors return the same fields |
| Q-API-4 | Pagination for lists | Standard | Any endpoint that returns a list accepts page and limit |

## Security

The reference is OWASP (Cheat Sheets and ASVS). All Basic items are required because authentication is a requirement.

| ID | Standard | Track | How we measure |
| :-: | :--- | :-: | :--- |
| Q-SEC-1 | Hashing with argon2id, or bcrypt with a cost of 10 or more | Basic | The code |
| Q-SEC-2 | No secrets in the repository; an env.example file with no values | Basic | Repository check + secret scanning in GitHub |
| Q-SEC-3 | Every protected endpoint checks permission on the server | Basic | A rejection test for each role |
| Q-SEC-4 | Tokens in httpOnly and Secure cookies, or a short-lived JWT with refresh | Standard | The code |
| Q-SEC-5 | Rate limit on login | Standard | 6 wrong attempts get rejected |
| Q-SEC-6 | Password reset with a one-time token that expires | Advanced | Expiry test |

## Tests

| ID | Standard | Track | How we measure |
| :-: | :--- | :-: | :--- |
| Q-TST-1 | Unit tests for business rules | Basic | They pass in CI |
| Q-TST-2 | An integration test for each endpoint | Standard | They pass in CI |
| Q-TST-3 | An E2E test for the main flow on staging | Standard | It passes before every presentation |
| Q-TST-4 | Coverage: Basic 60%, Standard 75%, Advanced 90% for business rule code | By track | Coverage report in CI |

**Coverage limits:** the Google Testing Blog considers 60% acceptable, 75% good and 90% excellent. The number alone is not enough; what matters is that the tests check the business rules.

**E2E on staging, not on production:** the test writes data. On production, a smoke test is enough: the page opens and login works.

## Source control management (SCM)

| ID | Standard | Track | How we measure |
| :-: | :--- | :-: | :--- |
| Q-SCM-1 | No direct push to the main branch; everything goes through a PR | Basic | Branch protection or a ruleset (see decision D-04 in the [Decision menu](./Kit-04-Decision-Menu.md)) |
| Q-SCM-2 | Every PR is reviewed by a member who did not write it | Basic | Review history |
| Q-SCM-3 | Branch names follow the team's decision (D-05) | Basic | Branch list |
| Q-SCM-4 | Commit messages in Conventional Commits format | Standard | Automatic check or review |
| Q-SCM-5 | Small PRs: fewer than 400 changed lines | Standard | GitHub shows the count; for an exception, write the reason in the PR |
| Q-SCM-6 | CI passes before merge | Standard | Required status check |

The 400-line limit: the SmartBear/Cisco study says review quality drops after 200–400 lines. [recommendation]

## Front end and user experience

| ID | Standard | Track | How we measure |
| :-: | :--- | :-: | :--- |
| Q-UX-1 | Every screen shows: loading, empty, error, success | Basic | Screenshots or Storybook |
| Q-UX-2 | The front end matches Figma | Basic | Screen-by-screen comparison |
| Q-UX-3 | Works on mobile (375 pixels wide) | Standard | Screenshot |
| Q-UX-4 | Lighthouse Accessibility 90 or more | Standard | Lighthouse report |
| Q-UX-5 | Arabic and RTL support if the team decides so (D-16) | By decision | Screenshot |

## Operations and deployment

| ID | Standard | Track | How we measure |
| :-: | :--- | :-: | :--- |
| Q-OPS-1 | The project is deployed at a public URL from week 5 | Basic | The URL in the README |
| Q-OPS-2 | The README has: local setup, the deployment URL, demo accounts, documentation links | Basic | A reader from outside the team runs it |
| Q-OPS-3 | A staging environment separate from production | Standard | Two URLs |
| Q-OPS-4 | A simple load test: 10 virtual users for 60 seconds on 3 endpoints, p95 response under 500 milliseconds | Advanced | A k6 report or a similar tool |
| Q-OPS-5 | Lighthouse Performance: LCP under 2.5 seconds and TBT under 200 milliseconds | Standard | Lighthouse report |

**Why TBT and not INP:** INP needs real users to measure it on their devices. Lighthouse measures in the lab, and the lab substitute is TBT. The limits come from web.dev.

## Traceability

| ID | Standard | Track | How we measure |
| :-: | :--- | :-: | :--- |
| Q-TRC-1 | Every user story has 4 links: Figma screen, endpoint, test, issue | Standard | Traceability table ([example](./Kit-07-Design-Inputs.md)) |
| Q-TRC-2 | An automatic check in CI that blocks forbidden tools | Standard | A script that checks dependencies and imports ([example](./Kit-08-Templates.md)) |

## Definition of Done

A task is not done unless:

1. The code is merged into the main branch through a reviewed PR.
2. The tests your track requires pass in CI (Basic: unit tests for business rules).
3. The documentation is up to date: OpenAPI if an endpoint changed, the ER diagram if the database changed.
4. It is deployed to staging (or production if you have no staging) **before the end of the week**, manually or by automatic deployment.
5. The compliance gate is not broken.
6. The issue is closed and linked to the PR.

## Sources

| Source | Supports |
| :--- | :--- |
| ISO/IEC 25010 | Splitting quality into characteristics |
| OWASP Cheat Sheets (Password Storage, Authentication, Session) | Q-SEC |
| RFC 9457 | Q-API-3 |
| c4model.com | Q-ARC-1, Q-ARC-4 |
| Google Testing Blog (Code Coverage Best Practices, 2020) | Q-TST-4 |
| web.dev (Core Web Vitals, TBT) | Q-OPS-5 |
| SmartBear Code Review Study | Q-SCM-5 |
| conventionalcommits.org | Q-SCM-4 |
| Nielsen Norman Group (Why You Only Need to Test with 5 Users) | G3 [assumption] |
