---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "How the kit works on top of Stratum: a shared team vault with the shared code repository inside it, how each one ignores the other, the code repository rules, the links between decisions and tasks, and agent sessions."
---


# The kit inside Stratum

Back: [Start here](../../02-Areas/Capstone-En/Capstone-En.md).

## What Stratum is, in simple terms

Stratum is a ready-made folder for notes and projects. An AI agent (Claude Code, Codex, Cursor or Gemini CLI) keeps it in order, following rules written in an AGENTS.md file. Its changes are checked before they are saved, and every saved version is kept in git and can be restored. Obsidian is optional. Source: github.com/Saud-Zaid/Stratum.

**The kit and Stratum complete each other:** Stratum gives you the organized place, the agent, the checks and the version history. The kit tells the agent what to do in the capstone project: ask the team the decision questions, record the decisions, and track what is done and what remains.

## Before you install

> [!WARNING]
> - **System:** Stratum (beta version) supports Linux and macOS. Windows is experimental in this version, and Windows on an ARM processor does not work yet. The commands in this file are for Linux and macOS; on Windows, replace `.venv/bin/python` with `.venv\Scripts\python.exe`.
> - **Data:** Your notes reach the provider of the AI model your agent uses. Do not put real user data in them.
> - **Cost:** The agent (Claude Code or another) may need a subscription or a paid key. Stratum itself is free for non-commercial use.
> - **Program policy:** Using an AI agent falls under decision D-14 in the [decision menu](./Kit-04-Decision-Menu.md). Ask your mentor.
> - **Kit file:** Download the pack file and its sha256 file from the Releases page of the kit repository, and keep them **outside** the vault.

## The layout: a repository inside a repository

Each team has **two shared repositories** on GitHub, one inside the other on the computer. **The vault repository is always private**, because it holds the meeting minutes, the mentor's answers and the team agreement. The code repository is public or private, depending on D-04.

```text
team-vault/                          Repository 1: the team's Stratum vault (shared)
├── AGENTS.md                        Stratum rules for the agent
├── 02-Areas/Capstone-En/Capstone-En.md  The kit's start page
├── 03-Resources/Capstone-En/        The kit's guides (installed as a pack)
├── Templates/Capstone-En/           Templates: decision, minutes, weekly report, and the project template
├── AI-Agent/skills/bp-capstone-en/  Agent instructions for running the kit
└── 01-Projects/<project-name>/
    ├── <project-name>.md            Project page
    ├── decision-log.md              Decision log
    ├── done.md / remaining.md       What is done and what remains
    ├── mentor-questions.md / mentor-answers.md
    ├── research/ ideas/ meetings/
    └── code/                        Repository 2: the project code (shared, separate git)
        ├── .stratum-project         Marker: "this is a separate repository"
        ├── AGENTS.md                Code rules (below)
        ├── frontend/ backend/ docs/
        └── .github/workflows/
```

If the mentor says "one repository per part" (decision D-03), then instead of one repository, `code/` holds `code/frontend/` and `code/backend/`, each a separate repository with its own marker.

## How the vault ignores the code repository

| Option | How | Advantages | Disadvantages |
| :--- | :--- | :--- | :--- |
| **Nested clone + a line in gitignore (the Stratum way)** | The Stratum command `project_repo.py clone <url> <folder>` clones the repository, adds the `.stratum-project` marker, and adds the folder to the vault's gitignore | Two separate histories; Stratum guards prevent mixing them; one command | Each member clones the code with a second command after cloning the vault |
| git submodule | The vault records a specific commit of the code repository | `git clone --recurse-submodules` clones both at once | Stratum's pre-commit guard reports any recorded nested repository (gitlink); every code update needs a commit in the vault; beginners get lost in "detached HEAD" |
| Nested clone without ignore | A normal `git clone` inside the vault | Nothing new to learn | `git add -A` in the vault records the repository by mistake as a gitlink; the Stratum check (doctor) reports it |

**Recommendation: the first one.** It is the way Stratum is built, and it needs no change to Stratum. In the marker, Stratum calls the code repository `level: 3` (code project).

**Once per team:** The first member clones the code with this command. If the command prints "marker written: commit it in the project", that member commits the `.stratum-project` file in the code repository and pushes it. The others get it ready-made when they clone. The path must be the same for everyone: `01-Projects/<project-name>/code`.

## Code repository rules (its AGENTS.md)

The Stratum command `project_repo.py new` writes an AGENTS.md for a new repository, but `clone` does not write one for an existing repository. Add this file to the code repository once (in English, because agent files are in English), and edit the parts in {} to match your decisions:

```markdown
# AGENTS.md: {project-name} code repository

This folder is its own git repository inside the team's Stratum vault. Only this file and this
repository's git apply here. Edit, stage, commit and push only in this repository. For a change
in the vault (decisions, done, remaining, research), stop and ask the user to start a session
at the vault root.

The team kit is at ../../../03-Resources/Capstone-En/ (read only from here).

## Branches
- Never commit to main. One branch per issue: <type>/<issue-number>-<short-desc>,
  for example feat/42-login-form. Types: feat, fix, docs, test, refactor, chore.

## Commits
- Conventional Commits: type(scope): summary, for example feat(auth): add logout endpoint.

## Pull requests
- Title in the same format. Body: "Closes #<issue>" and "Refs DR-<n>" when a team decision applies.
- At least one approval from a member of another area. CI green. Under 400 changed lines, or say why.
- Line "AI-assisted: yes/no, and where" ({policy from decision D-14}).

## CI and compliance
- .github/workflows/ci.yml runs lint, tests and build on every PR.
- .github/workflows/compliance.yml runs scripts/check_banned.sh: no BaaS, no hosted auth provider,
  no fake persistence. Never weaken or skip it; a failure means the change is wrong.

## Never
- Secrets in the repository (use .env, keep .env.example without values).
- Edit files outside this folder.
```

The check script and the PR and issue templates are in [the templates](./Kit-08-Templates.md).

**Stratum checks do not reach here:** The vault tools skip the code repository, so the pre-commit check (secrets, frontmatter) does not run on it. Make up for it in CI: turn on secret scanning in GitHub, or add gitleaks to the ci.yml file.

## Linking decisions and tasks

- **Tasks live in the code repository** (issues in GitHub Projects). They are the reference.
- **Team decisions live in the vault** (`decision-log.md`), each decision with a number DR-n.
- **Technical decisions** (authentication, technologies, hosting) become an ADR in `code/docs/adr/`, because the evaluator reads the code repository. The log in the vault links to them.
- **Issue to decision:** In the issue description: `Refs DR-7` with a link to the log file in the vault repository on GitHub.
- **Decision to issues:** Under each decision in the log: "Tasks: #12, #13".
- **PR to issue:** `Closes #12` closes the task automatically on merge.
- **What remains:** `remaining.md` links each week to a milestone or iteration in GitHub Projects. It is not a duplicate task list.
- **What is done:** `done.md` at the end of each week: links to the merged PRs and the deployment.

## New member: how to clone both

Tell the agent step by step, or run the steps yourself:

1. Clone the team vault: `git clone <vault-url> team-vault`, then `cd team-vault` and `./setup.sh` (on Windows: `setup.ps1`).
2. Open the agent in `team-vault`. The settings file `AI-Agent/owner.md` is filled in by the team (below), so there is no need to answer the setup questions.
3. Clone the code repository in its place: `.venv/bin/python AI-Agent/scripts/project_repo.py clone <code-url> 01-Projects/<project-name>/code`.
4. Check: `.venv/bin/python AI-Agent/scripts/project_repo.py doctor` shows no warning.
5. Run the project as the code repository's README says.

## The shared vault: usage rules

A Stratum vault is designed for one person. A team can share it with these rules:

- **One settings file for the team:** `AI-Agent/owner.md` has one name line. Write the team name in it, the shared reply language, `push without asking: yes`, and `backup remote` = the vault repository URL.
- **Pull before, push after:** Each member runs `git pull` before starting the agent, and the agent pushes after each task.
- **Stratum's internal records:** If two computers write to the `AI-Agent/state/*.sqlite3` files and then sync, you get a conflict that does not resolve automatically (Stratum guide, section "Syncing the vault between devices"). If a conflict appears in them, **stop** and ask the agent to explain before any fix.
- **Writing in team files:** One file per meeting and per report, instead of one file everyone writes in, reduces conflicts.

These rules are a temporary solution. The changes that would make Stratum support teams are written as a proposal for the supervisor.

## Agent session: in the vault or in the code

| Session started in | Reads | Edits and commits in | If you ask for something in the other place |
| :--- | :--- | :--- | :--- |
| Vault root | The vault's AGENTS.md + the bp-capstone-en skill | The vault only: decisions, done, remaining, research, minutes | Stops and says: "Start a session inside the code folder" |
| The `code/` folder | The code's AGENTS.md (takes priority) | The code repository only: code, docs, PRs | Stops and says: "Start a session at the vault root" |

This is Stratum's "one home repository" rule: each session commits in the repository it started in.

## How the agent uses the kit (in the vault)

1. **Start:** "Let's start the capstone project" leads the agent to create the project folder from the `Templates/Capstone-En/` templates, ask the five track questions, and record the track.
2. **Decisions:** Each week it looks at the decisions that are now due ([decision menu](./Kit-04-Decision-Menu.md)). For each decision it shows the goal, the benefit, the three options and the recommendation, **and asks the team**. It does not decide for them.
3. **Recording:** After the answer, it writes the decision record (the choice, who decided, and why) and commits.
4. **Tracking:** At the end of the week it compares the deliverables with remaining.md, updates done.md with the links, and reminds the team of the compliance gate items that are due.
5. **Limits:** It does not change the compliance gate, does not approve a decision without the team's answer, does not write secrets, and writes any message to the mentor as a draft for the team.

## Installing and updating the kit

The kit comes as a blueprint pack: a `capstone-en-<version>.stratum-pack.zip` file with a sha256 file. The code repository files (CI, compliance check, AGENTS.md) are inside the same pack in `03-Resources/Capstone-En/code/`, and the agent copies them to your repository with your approval. Download both files together: without the sha256 file, the install cannot verify the file. One team member tells the agent in the vault: "Add this pack: <path>". The command first does a trial run without writing, then installs and commits, and the others get it with `git pull`. The pack writes only to `Templates/Capstone-En/`, `02-Areas/Capstone-En/`, `03-Resources/Capstone-En/` and its skill folder, and it does not touch your project folder.

Updating: one member tells the agent "Update the capstone pack with this file", pushes, and the others pull. Watch out for four things:

- If you and the kit changed the same lines, the update stops and writes nothing. The only fix is `--keep <file>`: you keep your version, and that file no longer gets updates from the kit.
- A kit file you deleted stays deleted.
- A fix in a template does not reach the files you already created from it (decision log, minutes). The release notes say if you need a manual edit.
- Read the trial run output (`--dry-run`) before updating, especially any change in the agent instructions file `bp-capstone-en`.

**Warning:** Stratum is in beta, and the commands may change until version 1.0 (expected in February 2027, according to its README). If your term goes past that date, [recommendation] install one version for the whole term, and update between phases.

## Without Stratum

Each release has a second, plain zip file with the files as Markdown for this case.

The kit is plain Markdown. A team that does not use Stratum copies the folder into `docs/` in the code repository and works manually ([Start here](../../02-Areas/Capstone-En/Capstone-En.md)).
