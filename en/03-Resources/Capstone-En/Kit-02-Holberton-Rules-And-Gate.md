---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "The Holberton capstone rules with a pass/fail compliance gate and the deliverables for each week, for any team."
---


# Holberton rules and compliance gate

> [!WARNING]
> This is a summary of the rules as a Term 3 team received them (December 2026), and they have no public link. **Compare it with the official version you have from the program** before week 2, and write any difference in your decision log. Your version is the reference, not this file.

Back to: [Start here](../../02-Areas/Capstone-En/Capstone-En.md).

## The rule in one sentence

**If a tool writes the server, the login or the database for you, it is banned.** You may use tools that help you write them yourselves (a framework, an ORM, a hashing library). You may not use tools that do the work for you.

## Required [requirement]

1. **A real database:** a schema you design, migrations, and CRUD operations through the API.
2. **A server you write yourselves:** routes, controllers and services, plus:
   - auth you write yourselves: sign up, log in, password hashing, sessions or JWT, and roles if you need them;
   - validation, errors and business rules;
   - a direct connection to the database (driver or ORM);
   - endpoint documentation (OpenAPI preferred).
3. **A front end:** web, mobile or desktop. It calls the API, shows loading and error states, and runs the core CRUD flows end to end.

## Allowed [requirement]

- Any language, framework, database or hosting.
- A managed database used only as a database: RDS, Neon, or Supabase (as a database only).
- External APIs as features.
- File storage such as S3, with the metadata in your database.
- AI for mockups. You write the final front end yourselves, and it matches Figma.
- A provider that sends OTP or email, while your server owns the token logic.
- Firebase only for FCM, analytics or static file hosting.
- GraphQL, and relying on an ORM alone.

## Banned [requirement]

| Banned | Why it is banned (in a word) |
| :--- | :--- |
| Firebase as a server, Supabase Auth/RLS/auto-REST, Appwrite, PocketBase, Parse | They build the server and auth for you |
| Hasura as an API, Strapi or Directus as a server, any tool that generates CRUD automatically | They generate the API for you |
| Airtable or Notion as a database | Not a database you design |
| Bubble, Retool, Glide, AppSheet | No-code platforms |
| Auth0, Firebase Auth, Supabase Auth, Clerk, Cognito as the main auth | They do the login for you |
| Fake storage: memory, JSON files, Sheets, localStorage | The data gets lost and there is no database |

## Compliance gate

Each item is **pass or fail**. [recommendation] Check it three times: after choosing the technologies (week 4), at the end of week 5, and at the end of week 10. Any fail stops progress until it is fixed. Every track applies it in full.

| No. | Requirement | Evidence |
| :-: | :--- | :--- |
| C-01 | A real database with a schema you designed | An ER diagram in the repository that matches the tables |
| C-02 | Every schema change goes through migrations | Building the database from scratch with one command |
| C-03 | The server is written by you, split into routes, controllers and services | The folder structure + an endpoint that passes through the layers |
| C-04 | No auto-generated CRUD as the server | The dependency file (package.json or requirements.txt) |
| C-05 | Auth written by you, with hashing | The code + a test that proves the password is not stored as plain text |
| C-06 | No external main auth provider | The dependency file |
| C-07 | The server checks permissions | A test: a regular user is rejected on the admin endpoint or on someone else's data |
| C-08 | Validation, errors and business rules in the server | Wrong input returns a clear error with the correct HTTP code |
| C-09 | A direct connection to the database (driver or ORM) | The connection file |
| C-10 | Endpoint documentation | An OpenAPI file or a published documentation page |
| C-11 | The front end only calls the API and shows loading and error states | The code + a screenshot of each state |
| C-12 | The core CRUD flows work from the front end to the database | A live demo or an E2E test |
| C-13 | The front end is written by you and matches a hand-made Figma design | Figma link + a screen-by-screen comparison |
| C-14 | No fake data storage | localStorage only for UI preferences; login tokens in httpOnly cookies (OWASP recommendation: localStorage is exposed to XSS attacks) |
| C-15 | Files (if any) in external storage, with the metadata in the database | The files table in the schema |
| C-16 | OTP and email: the provider sends; the server generates the token, stores it encrypted, verifies it and sets its expiry | The code + an expiry test |
| C-17 | Firebase (if used) only for FCM, analytics or static hosting | The dependencies + the code that imports from it |

**Note on C-17:** in npm, the firebase package is one package that includes both auth and notifications. Checking the package name is not enough. The correct check searches the code for imports of the banned parts (such as firebase/auth and firebase/firestore). A ready example is in the [Templates](./Kit-08-Templates.md).

## Deliverables for each week [requirement]

Weeks are numbered. You calculate the dates from your start date ([Start here](../../02-Areas/Capstone-En/Capstone-En.md)).

| Week | Phase | Required |
| :-: | :--- | :--- |
| 1 | Idea | Form the team, at least 3 ideas, then choose one idea |
| 2 | Charter | Purpose + 2–3 SMART goals, stakeholders and roles, in/out of scope, risks and mitigations, high-level plan |
| 3 | Design | user stories, Figma (no screenshots or generated pages), architecture diagram, ER diagram |
| 4 | Technical documentation | sequence diagrams, internal and external API specs, SCM plan and QA plan, technical justifications |
| 5 | MVP: setup | FE, BE and DB repositories running for every member, everything deployed, a project management tool, a task for each member |
| 6 | MVP: auth | Full auth + the home page |
| 7 | MVP | 50% of the main feature |
| 8 | MVP | 100% of the main feature |
| 9 | MVP | Secondary features and third-party integrations |
| 10 | MVP: quality | unit and integration tests, and optional features |
| 11 | Closing | Poster, presentation, landing page |
| 12 | Closing | Final review |

Details of each week and how to carry it out for your track: [Week-by-week guide](./Kit-06-Week-By-Week.md).
