---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "Ready templates for the team: team agreement, mentor questions with defaults, meeting minutes, stand-up, weekly report, risk register, GitHub templates, and the automated compliance check."
---


# Templates

Back: [Start here](../../02-Areas/Capstone-En/Capstone-En.md). Copy the template and replace every {..}.

## Team agreement

Based on the Team Expectations Agreement by Oakley and colleagues (2004) and on the team charter in the McMaster capstone project template. The idea: expectations **in numbers** that you agree on before they become a problem.

```markdown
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
```

Review the agreement at the end of week 4 and the end of week 8.

## First questions for the mentor

Send them in week 1. These are questions because the program requirements do not answer them. Every default below is **our guess**, not information about the program. Each question has a **default** you follow until the answer comes. Record the answer in an answers file.

| No. | Question | Default until answered |
| :-: | :--- | :--- |
| MQ-01 | One repository, or two for frontend and server? | One repository with folders |
| MQ-02 | Is a project management tool required? | GitHub Projects |
| MQ-03 | Is there a rubric with weights? | Equal weights for all deliverables |
| MQ-04 | Does the schedule shift for official holidays? | It does not shift; we plan reduced capacity |
| MQ-05 | What is the AI policy? | Allowed for help, and each member explains their code |
| MQ-06 | How do you measure each member's contribution? | GitHub history (commits, PRs and reviews) |
| MQ-07 | In what format do we send the weekly update? | The weekly report below |
| MQ-08 | What is the format and length of the poster and the presentation? | [assumption] A1 poster, 10-minute presentation + 5 for questions; we have no source |
| MQ-09 | Must the repository be public or private? | Public with a ruleset |

## Mentor answers

| No. | Date | Answer as given | What changed for us | Linked decision |
| :-: | :--- | :--- | :--- | :--- |
| MQ-{n} | {date} | {answer} | {for example: we changed D-03} | DR-{n} |

## Meeting minutes

```markdown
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
```

## Written stand-up

Three lines in the stand-up channel:

```text
Yesterday: {what I finished, with the issue or PR number}
Today: {what I will work on}
Blocker: {none | what is stopping me and who can help}
```

## Weekly report

```markdown
## Week {n} report ({date})

- Deliverable required this week: {from the requirements table}. Status: {complete | partial | late}
- Evidence link: {PR, Figma link, deployment link}
- Compliance gate: {all pass | item C-xx fails, and the fix: ...}
- Main problem: {..}
- Plan for next week: {..}
```

## Risk register

| No. | Risk | Likelihood | Impact | Prevention | Owner |
| :-: | :--- | :-: | :-: | :--- | :--- |
| R-01 | A member is absent or leaves | Medium | High | A second reviewer for each area; every member touches frontend and server | {name} |
| R-02 | A holiday period or Ramadan reduces hours | High | Medium | Do heavy work early; reduced-capacity plan (D-17) | {name} |
| R-03 | The free hosting plan changes or goes to sleep | Medium | Medium | A ready backup deployment; a video for the presentation | {name} |
| R-04 | A banned tool gets in by mistake | Low | Very high | Automated check in CI (Q-TRC-2) | {name} |
| R-05 | Scope grows | High | High | An "Out of scope" list and the "What to cut first" order | {name} |

## GitHub templates

File .github/ISSUE_TEMPLATE/story.yml:

```yaml
name: User story
description: A user story with acceptance criteria
labels: [story]
body:
  - type: input
    id: story
    attributes:
      label: Story
      placeholder: As a <role>, I want <action>, so that <benefit>
    validations:
      required: true
  - type: textarea
    id: criteria
    attributes:
      label: Acceptance criteria (Given / When / Then)
    validations:
      required: true
  - type: input
    id: figma
    attributes:
      label: Figma frame link
```

File .github/pull_request_template.md:

```markdown
Closes #

What changed:

How I tested it:

- [ ] Tests pass locally
- [ ] OpenAPI updated (if an endpoint changed)
- [ ] ER diagram updated (if the schema changed)
- [ ] No banned tool added
```

## Automated compliance check

A script that stops CI if a banned tool gets in (Q-TRC-2). It checks dependency files **and imports** (because the firebase package has both allowed and banned parts). Edit the list to match your copy of the requirements.

File scripts/check_banned.sh:

```bash
#!/usr/bin/env bash
set -euo pipefail
banned_pkgs='"(@supabase/supabase-js|appwrite|pocketbase|parse|@clerk/[a-z-]+|auth0|@auth0/[a-z-]+|hasura|strapi|@directus/[a-z-]+|airtable)"'
banned_imports="firebase/(auth|firestore|database|functions)|firebase-admin/(auth|firestore)"
fail=0
if grep -rEn --include=package.json "$banned_pkgs" . --exclude-dir=node_modules; then
  echo "Banned package found"; fail=1
fi
if grep -rEn --include=requirements*.txt -i "^(supabase|appwrite|pocketbase|auth0|firebase-admin)" .; then
  echo "Banned Python package found"; fail=1
fi
if grep -rEn --exclude-dir=node_modules --include=*.{js,jsx,ts,tsx} "$banned_imports" .; then
  echo "Banned Firebase import found (only messaging, analytics, hosting are allowed)"; fail=1
fi
exit $fail
```

File .github/workflows/compliance.yml:

```yaml
name: compliance
on: [pull_request]
jobs:
  banned-tools:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: bash scripts/check_banned.sh
```

**Limits of the check:** It catches common mistakes, not everything. Note: supabase-js is banned because it uses Supabase Auth and the automatic REST API. Using Supabase **as a database only** goes through a plain Postgres connection string from your server. The check does not catch this, because it is allowed.

## docker compose for the database

File docker-compose.yml (D-10):

```yaml
services:
  db:
    image: postgres:16
    environment:
      POSTGRES_USER: app
      POSTGRES_PASSWORD: app_dev_only
      POSTGRES_DB: app
    ports:
      - "5432:5432"
    volumes:
      - dbdata:/var/lib/postgresql/data
volumes:
  dbdata:
```

The password here is for local development only. Deployment passwords go in environment variables on the host, not in the repository.
