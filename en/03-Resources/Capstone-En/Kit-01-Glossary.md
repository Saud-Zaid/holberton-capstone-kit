---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "Glossary of technical terms in the capstone team kit, one plain line per term."
---


# Glossary

One line per term, in English alphabetical order. Back to: [Start here](../../02-Areas/Capstone-En/Capstone-En.md).

## Building terms

| Term | Plain meaning |
| :--- | :--- |
| API | The door the front end uses to talk to the server: URLs (endpoints) you send a request to and get data back |
| Auth | Confirming who the user is: sign up, log in, log out |
| Authorization | Once we know who you are: what you are allowed to see or change |
| BaaS | A ready-made service that does the server, auth or database for you (like Firebase). Banned in the core layers |
| Controller | The part of the server that receives the request, passes it to the service, and returns the response |
| CORS | A server setting that decides which sites may talk to it from the browser |
| CRUD | The four operations on data: create, read, update, delete |
| CSRF | An attack that makes your browser send a request in your name without you knowing; it matters if you use cookies |
| Endpoint | One URL in the API, like GET /api/v1/items |
| Hashing | Turning a password into text that cannot be turned back, so we do not store it as is |
| IDOR | A flaw: a user changes a number in the URL and reaches someone else's data |
| JWT | A signed "ticket" the user holds after login and sends with each request |
| Migration | A file that changes the database structure (new table, new column) in a recorded, repeatable way |
| ORM | A library that talks to the database through objects in your language instead of hand-written SQL (like SQLAlchemy) |
| Repository (data access layer) | The part of the server that only reads from and writes to the database |
| Schema | The structure of the database: tables, columns and relationships |
| Seed | Sample data loaded into the database with one command, for demos and tests |
| Service | The part of the server that holds the business rules (for example: you cannot book two appointments at the same time) |
| Session | Another way to log in: the server keeps your session and gives you a cookie |
| Validation | Checking input before we accept it (is the email valid? is the number positive?) |

## Design and documentation terms

| Term | Plain meaning |
| :--- | :--- |
| ADR | A short record of a technical decision: what we decided, why, and the alternatives |
| C4 | A way to draw the architecture in levels: the whole system, then its parts, then what is inside them |
| ER / ERD | A diagram of the tables and their relationships |
| Figma | A tool for designing screens |
| Given/When/Then | A format for writing an acceptance criterion: given this state, when this happens, then this is expected |
| INVEST | Six qualities of a good user story: independent, negotiable, valuable, estimable, small, testable |
| MoSCoW | A way to rank priorities: must, should, could, won't |
| MVP | The smallest version of the product that works and solves the core problem |
| OpenAPI | A file that describes every API endpoint in a format that people and tools can read |
| Sequence diagram | A diagram that shows the order of messages between parts in one process (like login) |
| SMART | A goal that is specific, measurable, achievable, relevant to the project, and time-bound |
| User story | A description of a feature from the user's view: "As a … I want … so that …" |
| 3NF | A rule for designing tables: each piece of information in one place, with no duplication |

## Teamwork terms

| Term | Plain meaning |
| :--- | :--- |
| Branch | A separate copy of the code you work in without affecting the main one |
| CI | Automatic runs of checks (lint, tests) on every pull request |
| Definition of Done | The conditions that must be met before we call a task "done" |
| Deploy | Putting the app on a server with a public URL |
| E2E test | A test that goes through the whole system like a user: from the front end to the database |
| Integration test | A test of an endpoint with a real database |
| Iteration / Sprint | A fixed work period (one or two weeks) that we plan and review |
| Lint | A tool that checks code style and simple mistakes automatically |
| Pull request (PR) | A request to merge your branch into main, reviewed by a teammate before the merge |
| Ruleset / Branch protection | A GitHub setting that blocks merging without review and checks |
| Staging | A copy of the app that looks like production, where we test before deploying |
| Unit test | A test of one small piece of code on its own |
| Webhook | A URL that a service (like GitHub) sends an automatic notice to when an event happens |
| WIP limit | A limit on how many tasks one person works on at the same time |

## Measurement terms

| Term | Plain meaning |
| :--- | :--- |
| Coverage | The share of code lines that the tests run through |
| LCP | How many seconds the page takes until its largest part appears |
| p95 | The time that 95% of requests are faster than |
| TBT | How many milliseconds the page is "frozen" and does not respond while loading (measured with Lighthouse) |

## Tools and Stratum terms

| Term | Meaning in a few words |
| :--- | :--- |
| PaaS | A platform you deploy code to, which runs the server for you (like Render) |
| httpOnly cookie | A cookie that JavaScript on the page cannot read, so it protects the login token from theft |
| Refresh token | A long-lived token that gets a new login token when the short one expires |
| OAuth | Logging in through another account (Google or GitHub), implemented in your own server |
| Conventional Commits | A commit message format: a type, then a description, like feat: add login |
| docker compose | A file that runs several containers (for example, the database) with one command |
| Kanban | A board of columns (not started, in progress, done) with a limit on tasks in progress |
| Sub-issue | A small task under a bigger task in GitHub |
| Fork | A copy of a repository in your account, linked to the original |
| .gitignore | A file that tells git what to ignore and not save |
| Submodule | A repository inside a repository; the outer one stores the version number of the inner one |
| AGENTS.md | A rules file that an AI agent reads first when it starts in the folder |
| Stratum | A ready-made folder for notes and projects that an AI agent organizes; its changes are checked before they are saved, and every saved version is kept |
| Blueprint pack | A bundle of templates and files added to a Stratum vault with one command and updated with one command |
| Vault | The main folder in Stratum or Obsidian that holds all the notes |
