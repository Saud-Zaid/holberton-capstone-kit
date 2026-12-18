---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "The team's decision menu: for each decision, its goal and benefit, the three most popular and best options with their pros and cons, a recommendation for each track, and when to decide."
---


# Decision menu

Back: [Start here](../../02-Areas/Capstone-En/Capstone-En.md).

## How to use it

- The kit **suggests** and the team **decides**. No decision here is binding except the compliance gate ([the rules](./Kit-02-Holberton-Rules-And-Gate.md)).
- Every decision uses the same layout: the **Goal** (why you must decide it), the **Benefit** (what you gain if you decide it early), **three options** (the most popular and the best) with their pros and cons, and the **Recommendation** for each track.
- **How we picked the three:** popularity comes from the Stack Overflow Developer Survey (2024 and 2025) when the survey covers the question. Quality comes from official documentation and well-known references (OWASP, GitHub, Scrum Guide). A decision with no survey has the source of its options written next to it.
- The survey numbers measure **developers in general**, not Holberton students. Popular means more references and answers when you get stuck. It does not mean the option is better for you.
- If you cannot decide on time, take the **Recommendation** and move on. You can come back to it.
- Record every decision you make with the [decision template](./Kit-05-Decision-Record-Template.md): the options, the choice, who decided, and why. **Do not copy another team.** Choose based on your own experience and time.

Key for "Who decides": **Team** = consensus or a vote in a meeting. **Mentor first** = ask the mentor before deciding, because the answer depends on your program's rules. **Area owner** = the member responsible decides and informs the others.

## Summary of decisions

| ID | Decision | Week | Who decides | Recommendation |
| :-: | :--- | :-: | :--- | :--- |
| D-01 | Task management tool | 1 | Team | GitHub Projects |
| D-02 | Communication channel | 1 | Team | Discord |
| D-03 | Number of repositories | 2 | Mentor first | One repository with folders |
| D-04 | Repository privacy and branch protection | 2 | Mentor first | Public with a ruleset |
| D-05 | Branch naming | 2 | Team | type/number-description |
| D-06 | Work rhythm | 2 | Team | Weekly cycle |
| D-07 | Authentication method | 4 | Server owner | Cookie-based sessions |
| D-08 | Technologies (stack) | 4 | Team | What most of the team knows |
| D-09 | Hosting | 4 | Operations owner | A PaaS platform |
| D-10 | Docker | 4 | Team | compose for the database only |
| D-11 | Where documentation lives | 2 | Team | A docs folder in the repository |
| D-12 | Role assignment | 1 | Team | An owner per area + a reviewer from another area |
| D-13 | Meeting rhythm | 1 | Team | Written stand-up + weekly meeting |
| D-14 | AI policy | 1 | Mentor first | Allowed for help, with understanding |
| D-15 | Documentation language | 2 | Team | English for the repository |
| D-16 | Interface language | 3 | Team | One language, with a structure that allows translation |
| D-17 | Irregular weeks | 4 | Mentor first | Planned reduced capacity |
| D-18 | Database | 4 | Database owner | PostgreSQL |
| D-19 | Where team records live | 1 | Team | A shared Stratum vault with the code repository inside it |

## D-01 Task management tool

**Goal:** One place where everyone can see who is working on what, and what is late. The program requires a project management tool and a task for each member.

**Benefit:** No task gets lost, the mentor sees progress at a glance, and each member's contribution is visible.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **GitHub Projects** | Inside GitHub; links the task to the branch and the PR automatically; free | The full setup (fields, dependencies) is heavy for a beginner | All tracks |
| Jira | The most used among developers (46% in 2025); asked for in the job market | Learning curve; the GitHub link needs setup | A team that wants to practise a company tool |
| Trello | The simplest board; anyone learns it in minutes | Its use dropped (14% in 2025); does not link to the code automatically | A team of complete beginners |

**Recommendation:** Basic: GitHub Projects with three fields only (Status, Iteration, Assignee). Standard and Advanced: the same tool with sub-issues, "blocked by" and automation. **Evidence:** GitHub (the whole platform, not Projects alone) became the most desired collaboration tool in 2025, and Jira the most used (Stack Overflow Survey 2025 and the Stack Overflow blog 2026). Projects itself has no number in the survey.

## D-02 Communication channel

**Goal:** A place for daily talk, questions and alerts, away from your personal chats.

**Benefit:** Conversations stay organized in channels, and GitHub alerts reach you without opening the site.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **Discord** | The most popular among learners (70% in 2024); free; voice channels; GitHub alerts through a webhook, no bot needed | Some students do not use it | All tracks |
| Microsoft Teams | The most popular among professionals (56% in 2024); you may already have a university account | Heavy; the GitHub link needs an app | A team that already uses it |
| Slack | Excellent official GitHub integration; common in startups | The free plan hides messages older than 90 days | A team that wants the company experience |

**Recommendation:** Discord for all tracks. Keep WhatsApp for emergencies only, because conversations get lost there. **Evidence:** Stack Overflow's press release for the 2024 survey.

## D-03 Number of repositories

**Goal:** Decide where the frontend, backend and database code live. The program text mentions "FE/BE/DB repositories" and does not say whether these are three repositories or three parts.

**Benefit:** This decision shapes CI, tracking and deployment from the start. Changing it later is costly.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **One repository with folders** (frontend, backend, docs) | One issue and one PR for a whole feature; simplest for a beginner | CI needs path filters | All tracks |
| Two repositories (frontend, backend) | Separate deployment is easier; each side is independent | One feature needs two PRs | A team with frontend-only and backend-only members |
| Three repositories (FE, BE, DB) | Closest to the literal program text | The database repository holds only migrations; tracking is spread over three places | If the mentor asks for it |

**Recommendation:** **Ask the mentor first.** Until they answer: one repository with folders. **Evidence:** The program text (week 5) and GitHub's documentation on repositories; no survey.

## D-04 Repository privacy and branch protection

**Goal:** Block direct pushes to the main branch, and decide who can see the code.

**Benefit:** Every change goes through review, and nobody breaks the working version by mistake.

Branch protection is free on public repositories. On private ones it needs a paid plan. [assumption: from GitHub's documentation at the time of writing; check the plans page.]

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **Public with a ruleset** | Free protection; employers (and the evaluator, if there is one [assumption]) can see it | The code is exposed; any secret in it leaks | If the program allows it |
| Private, in the account of a student who has GitHub Pro | Protection + privacy; Pro is free for students through the Student Developer Pack | The repository is under one member's name | If the program requires privacy |
| Private, in an organization on the Team plan | Protection + privacy + shared ownership | Paid, unless the program has an organization | If the program provides an organization |

**Recommendation:** **Ask the mentor** about privacy. Until they answer: public with a ruleset, and no secrets in the repository.

## D-05 Branch naming

**Goal:** Each branch name says what it contains and which task it is for.

**Benefit:** You know which branch belongs to which task without asking, and the task links to the code automatically.

| Option | Example | Pros | Cons |
| :--- | :--- | :--- | :--- |
| **type/number-description** | feat/42-login-form | The type matches Conventional Commits; the number links the task | Longer |
| The "Create a branch" button in GitHub | 42-login-form | One click from the task page, and it links automatically | No type |
| name/description | sara/login-form | Shows who owns the branch | Does not link the task |

**Recommendation:** The first for all tracks. The Basic track can use the GitHub button and add the type at the start of the name. **Evidence:** conventionalcommits.org and GitHub's documentation on creating a branch from a task.

## D-06 Work rhythm

**Goal:** How you split the 12 weeks into work cycles.

**Benefit:** You plan once per cycle instead of every day, and you find out early if you are behind.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **Weekly cycle** (plan on Sunday, review at the end of the week) | Matches the program's weekly deliverables | Planning every week | All tracks |
| Two-week cycle (Scrum) | Less planning | Does not match the weekly delivery; delays show up late | Rarely, in 12 weeks |
| Continuous Kanban with a work-in-progress limit | Flexible; no periodic planning | Needs discipline; easy to lose the weekly goal | An advanced, disciplined team |

**Recommendation:** A weekly cycle for all tracks. **Evidence:** The Scrum Guide 2020 sets one month as the maximum cycle; one week matches the program's rhythm.

## D-07 Authentication method

**Goal:** How users prove who they are after they log in. The program requires authentication **that you write yourselves**.

**Benefit:** This decision shapes the API, the interface and the security tests. Changing it in week 7 is costly.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **Cookie-based sessions (httpOnly)** | Simplest and safest for a beginner; logout and revocation are easy | Sessions are stored on the server or in the database; needs CSRF protection | Web, all tracks |
| JWT (short access + refresh) | Suits mobile and multiple servers | Harder to get right: refresh, revocation and storage | Mobile app, Advanced track |
| Your own accounts + login with Google or GitHub (OAuth) that you implement in your server | Users log in with one click; a skill employers want | More complex; your normal login must stay your own, and the provider is only a way to log in, not an authentication system (Auth0 and Clerk are not allowed) | Advanced track |

**Recommendation:** Basic: sessions. Standard: sessions or JWT, with an ADR. Advanced: JWT with refresh rotation if there is a mobile app. **Evidence:** OWASP Session Management and JWT Cheat Sheets. **Question for the mentor:** Do login libraries inside the framework (Django auth, Flask-Login, Passport.js) count as "authentication you write yourselves"? [assumption: probably yes, because they run inside your server, but check.]

## D-08 Technologies

**Goal:** The language and framework for the server and the interface.

**Benefit:** Everything after it (libraries, hosting, tests) depends on it.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| Node.js + Express, with a React frontend | The most popular (Node.js 49%, React 45%, Express 20% in 2025); one language for both sides | Organizing the project is up to you | A team that knows JavaScript |
| Python + FastAPI (or Django), with a React frontend | FastAPI grew fastest in 2025 (15%) and generates OpenAPI automatically; Django has migrations and a ready admin | Two languages in the project; choosing FastAPI or Django is a sub-decision with its own record | A team that knows Python |
| Next.js (frontend and server in one project) | 21% in 2025; one deployment | Server and frontend are intertwined; harder to prove layer separation (C-03) | Advanced track |

**Recommendation (selection rule):** Pick the option whose language most of the team knows. If it is a tie: the first, because it has more references. Do not learn a new language in 12 weeks. The Advanced track can, if at least one member knows it. **Evidence:** Stack Overflow Survey 2025 (framework numbers from published summaries of the survey).

## D-09 Hosting

**Goal:** Where the project is deployed at a public URL. The program requires "everything deployed" from week 5.

**Benefit:** Deploying early reveals environment problems before they pile up.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **A PaaS platform** (Render, Railway, Fly.io) + a managed database | Deploy straight from GitHub; least setup | Free plans sleep and change | Basic and Standard |
| A big cloud (AWS, Azure, Google Cloud) | The most popular (AWS 43% in 2025); a skill employers want | Complex; risk of a bill if you leave something running | Advanced |
| A virtual server (DigitalOcean, Hetzner) | Full control; fixed price | Security and updates are on you | Advanced, with Linux experience |

**Recommendation:** Basic and Standard: PaaS. Advanced: any of them. Record in the ADR the date you checked the free plan. **Evidence:** Stack Overflow Survey 2025 (AWS 43%, DigitalOcean about 10%, from published summaries); PaaS platforms have no number in it.

## D-10 Docker

**Goal:** How each member runs the project on their own machine with the same setup.

**Benefit:** The "it works on my machine" problem goes away.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| Run directly | Nothing new | Different versions on each member's machine | A team all on the same OS |
| **docker compose for the database only** | Everyone has the same database with one command; little to learn | Installing Docker | Basic and Standard |
| docker compose for everything | A fully identical environment | Learning curve | Advanced |

**Recommendation:** The second for Basic and Standard. **Evidence:** Docker is the most used infrastructure tool (59% of professionals in 2024).

## D-11 Where documentation lives

**Goal:** Where the documentation deliverables live (the charter, the diagrams, OpenAPI, ADRs).

**Benefit:** Any reader (the mentor, the evaluator if there is one, an employer) finds all the evidence in one place, and the documentation stays up to date with the code.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **A docs folder in the repository (Markdown)** | Updated in the same PR; Markdown is the most admired among developers | Large images make the repository heavy | All tracks |
| GitHub Wiki | Easy editing | Separate from the PRs | Notes that need no review |
| Confluence or Notion | Collaborative editing; Confluence is the second most popular tool, after Jira | Far from the code; links break | A team that chose Jira |

**Recommendation:** A docs folder for all tracks. **Evidence:** Markdown is the most admired documentation tool for the third year, and Jira and Confluence are the most used (Stack Overflow Survey 2025).

## D-12 Role assignment

**Goal:** Who is responsible for what.

**Benefit:** Nothing is "everyone's job", which means nobody's job, and one absent member does not stop a whole part.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **An owner per area + a reviewer from another area** | Clear responsibility; two people know each area | Needs discipline in reviews | All tracks |
| Roles rotate every two weeks | Everyone tries everything | A handover every two weeks | A team whose goal is learning more than the product |
| Each member takes a whole feature (interface to database) | Everyone is full-stack; less waiting between members | Conflicts in shared files | Advanced |

The usual areas: frontend, backend, database and operations, and quality and design. A team of 3 merges the database with the backend. A team of 5 splits the frontend or adds a test owner. **In every option:** each member writes server code and interface code at least once.

**Recommendation:** The first. **Evidence:** Atlassian Team Playbook (Roles and Responsibilities).

## D-13 Meeting rhythm

**Goal:** When and how you communicate about progress.

**Benefit:** Blockers show up within a day, not a week.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **Daily written stand-up + a weekly 30–45 minute meeting** | Works with different schedules | Writing needs commitment | All tracks |
| Daily 15-minute voice stand-up (Scrum) | Stronger communication | Hard to gather everyone every day | A team on the same schedule |
| Fully asynchronous (written only, no fixed meetings) | Works with very different schedules; everything is written down | Needs clear writing; hard discussions drag on | A disciplined team with far-apart schedules |

**Recommendation:** The first. **Evidence:** The Scrum Guide (15 minutes maximum), and the GitLab Handbook (asynchronous communication as the default).

## D-14 AI policy

**Goal:** When and how you use AI tools. The program text allows them for mockups and requires the final interface to be written by you. The rest is not specified.

**Benefit:** No surprises later, and every member can explain their code.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **Allowed for help; every member can explain any line they submitted; an "AI-assisted" line in the PR** | Speed with understanding and transparency | Needs honest review | The default |
| For mockups only | The narrowest reading of the text; safest | Slower | If the mentor asks for it |
| Areas the mentor sets (for example: allowed for tests and documentation, not allowed for business rules) | Clear and agreed | Needs the mentor to set them | If the mentor has a policy |

**Recommendation:** **Ask the mentor first.** Until they answer: the first option, written into the team agreement. **Evidence:** The program text (AI allowed for mockups, the final interface written by you); the rest is not specified in it.

## D-15 Documentation language

**Goal:** Which language you use for code, documentation and notes.

**Benefit:** A single reader (evaluator, employer, new member) understands everything.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **English for everything in the repository, any language for notes** | The repository works for your CV; notes are faster | Two languages | All tracks |
| English for everything | Language practice | Slower for daily discussion | A team comfortable in English |
| README in two languages (Arabic and English), the rest in English | Reaches local and global audiences | Every README update needs translating | A project with an Arabic-speaking audience |

**Recommendation:** The first. **Evidence:** No survey; the general rule is that employers and reviewers read the repository in English [assumption].

## D-16 Interface language

**Goal:** Which language the user sees the app in, and whether it supports right-to-left (RTL) direction.

**Benefit:** This decision sets the number of Figma screens and the amount of testing.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| One language | Simplest | Narrower audience | Basic |
| **One language with a structure that allows translation (separate text files)** | Adding a language later is easy | A little setup at the start | Standard |
| Two languages with RTL from the start | Wider audience; a skill employers want | Every screen twice in Figma; more testing | Advanced |

**Recommendation:** By track, as in the last column. **Evidence:** W3C Internationalization guidelines and RTL direction support.

## D-17 Irregular weeks

**Goal:** How you handle holidays, seasons and exams within the 12 weeks.

**Benefit:** You know your real capacity before building, not after you fall behind.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **Planned reduced capacity** (for example two thirds of the hours) | Realistic | Fewer features | All tracks |
| Move the heavy work before the period | The hard period is lighter | Pressure before it | If the period falls in the main-feature weeks |
| Shift the program schedule | Full weeks | Needs the program's approval | If the program shifts the schedule |

**Recommendation:** **Ask the mentor** whether the schedule shifts with official holidays. After that: reduced capacity, and optional features are the first thing to drop. **Evidence:** No external source; capacity planning is a general Scrum practice (commitment based on available days) [assumption].

## D-18 Database

**Goal:** The type of database. The program requires a real database with a schema and migrations.

**Benefit:** The ORM, the hosting and the ER diagram depend on it.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **PostgreSQL** | The most popular (49% in 2024, first for two years); free; many managed hosting options | None worth noting | All tracks |
| MySQL | Very common; many references | Fewer features than PostgreSQL for some data types | A team that knows it |
| MongoDB | Flexible for irregular data | Weaker schema, relations and migrations; harder to prove C-01 and C-02 | Not recommended here |

**Recommendation:** PostgreSQL. SQLite for local tests only. **Evidence:** Stack Overflow Survey 2024.

## D-19 Where team records live

**Goal:** Where the team's shared records live: the decision log, what is done, what is left, questions to the mentor and their answers, minutes, and research.

**Benefit:** Everyone sees the same version, and the AI agent knows where to write.

| Option | Pros | Cons | Fits |
| :--- | :--- | :--- | :--- |
| **A shared Stratum vault for the team (a private repository), with the code repository inside it** | Records, research and the kit in one place that the agent keeps organized; the code stays independent; the records stay private even if the code is public | Stratum is designed for one person: it needs usage rules (below) | A team that uses Stratum |
| A docs/team folder in the code repository | No new tool; goes through the PR; the evaluator can see it | Research and notes mix with the code; no agent organizes it | A team without Stratum |
| A shared Notion or Google Docs | Easy collaborative editing; everyone knows it | Far from the code and tasks; no agent organizes it; links break | A team without Stratum that prefers direct editing |

**Note on the first option:** Stratum has one settings file, and its internal records (SQLite) conflict if two machines write to them and then sync (Stratum guide, section "Syncing the vault between devices"). The usage rules are in [the Stratum layer](./Kit-10-Stratum-Layer.md).

**Recommendation:** The first for a team that uses Stratum, with the usage rules in [the Stratum layer](./Kit-10-Stratum-Layer.md). Technical decisions are also written as ADRs in the code repository so the evaluator can see them. Without Stratum: the second. **Evidence:** The Stratum guide (GETTING-STARTED), and the Stack Overflow Survey 2025 for documentation tools.
