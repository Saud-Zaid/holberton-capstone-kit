# Holberton Capstone Team Kit

A guide for Holberton School student teams working on the Term 3 capstone (Portfolio Project): 12 weeks, from choosing the idea to the final presentation. It is in English and Arabic, and you can read it right here on GitHub, with nothing to install.

The kit does not pick your idea or your technologies. For each decision it gives three options and a recommendation. You choose, and you record why.

> This kit is written by a student. Holberton School has not reviewed or endorsed it. Your mentor and the program rules always come first.

**Start reading:** [English start page](en/02-Areas/Capstone-En/Capstone-En.md) · [الصفحة العربية](ar/02-Areas/Capstone/Capstone.md). It ends with five steps for your first week.

## What is inside

| Part | What it gives your team |
| :--- | :--- |
| Choose your track | Five yes/no questions per member, about what you have built before. They set how deep the team goes: Basic, Standard or Advanced. The track is the kit's idea, not Holberton's. |
| Decision menu | 19 decisions (D-01 to D-19). Each has a due week, who decides (the team or the mentor), three options with pros and cons, and a recommendation. |
| Week by week | What to deliver each of the 12 weeks, and what to do when you fall behind. The weeks are the kit's plan; check them against your official dates. |
| Standards by track | Targets for tests, CI (tests that run on every push), environments and documentation. Most numbers cite a published source; the rest are marked `[assumption]`. |
| Holberton rules and compliance gate | A summary of the program rules as one Term 3 team received them in December 2026, and the checks every track must pass. The summary's one-line rule: if a tool writes the server, the login or the database for you, it is banned. Compare it with your official version. |
| Templates | Decision record, meeting minutes, written stand-up, weekly report, team agreement, mentor questions, risk register, and a project folder. |
| Code repository files | `AGENTS.md` (rules for an AI coding tool, if your team uses one), an issue template, a pull request template, a GitHub Actions workflow and a script that check the repository for those banned tools, and `docker-compose.yml`. |
| Glossary and pitfalls | Short meanings for the terms, and common mistakes, with their sources. |

A decision looks like this (from D-02, communication channel):

> **Recommendation:** Discord for all tracks. Keep WhatsApp for emergencies only, because conversations get lost there.

## Use it as plain Markdown

You only need GitHub, VS Code or any Markdown editor.

1. Read the `en/` or `ar/` folder here, or download `capstone-en-0.1.0-markdown.zip` (English) or `capstone-0.1.0-markdown.zip` (Arabic) from the [latest release](https://github.com/Saud-Zaid/holberton-capstone-kit/releases/latest).
2. Open the start page: `02-Areas/Capstone-En/Capstone-En.md` (English) or `02-Areas/Capstone/Capstone.md` (Arabic). The folder names come from the note system the kit also supports; you can ignore them.
3. The code repository files are in `03-Resources/<Capstone or Capstone-En>/code/`. Copy the ones you want into your team's repository. Files ending in `.md.txt` are stored that way so note apps do not treat them as notes; drop the `.txt` when you copy them (`AGENTS.md.txt` becomes `AGENTS.md`).
4. The templates are plain Markdown. A few lines at the top hold tags such as `<% tp.date.now("YYYY-MM-DD") %>`, which one Obsidian plugin fills in; in GitHub or VS Code, type the date and the title in their place.

## Use it with Stratum (optional)

<details>
<summary>Only if your team keeps its notes in Stratum with an AI agent</summary>

[Stratum](https://github.com/Saud-Zaid/Stratum) is a folder for notes and projects, opened in Obsidian, that an AI coding agent keeps in order. The kit installs into it as a pack. The pack adds a skill that tells the agent to create your project from the templates, ask your team each decision when it is due, record your answers, and copy the code repository files only after you say yes. The agent never chooses for the team. Ask your mentor before an AI agent works on your project code.

It needs Stratum 1.0.0-beta.10 or newer.

1. Download the pack file and its `.sha256` file from the [latest release](https://github.com/Saud-Zaid/holberton-capstone-kit/releases/latest), and keep them side by side, outside your vault:
   - English: `capstone-en-0.1.0.stratum-pack.zip` and `capstone-en-0.1.0.sha256`
   - Arabic: `capstone-0.1.0.stratum-pack.zip` and `capstone-0.1.0.sha256`
2. Ask your agent: «Add this pack file: ~/Downloads/capstone-en-0.1.0.stratum-pack.zip». Or run it yourself in the vault, a dry run first:

   ```sh
   .venv/bin/python AI-Agent/scripts/blueprint.py install ~/Downloads/capstone-en-0.1.0.stratum-pack.zip --dry-run
   .venv/bin/python AI-Agent/scripts/blueprint.py install ~/Downloads/capstone-en-0.1.0.stratum-pack.zip
   ```

   The install refuses the file if its sha256 (a fingerprint of the file) does not match the `.sha256` beside it. It writes the kit's files only under its own folders (`Templates/Capstone-En/`, `02-Areas/Capstone-En/`, `03-Resources/Capstone-En/` and `AI-Agent/skills/bp-capstone-en/`), plus Stratum's own record of the install. It never writes over a file you already have.
3. Open `02-Areas/Capstone-En/Capstone-En.md`. Kit guide 10 (`Kit-10-Stratum-Layer.md`) explains how a team shares one vault with the code repository inside it.

The Arabic and English packs can be installed side by side.

</details>

## Status

Version 0.1.0 is the first release. It has not yet been tried with a student team. Please open an issue if something is wrong or unclear.

## License

[MIT](LICENSE). Stratum itself has its own license; see its repository.

---

## بالعربي

حقيبة لفرق طلاب Holberton في مشروع التخرج (Portfolio Project) بالترم الثالث: ١٢ أسبوع من اختيار الفكرة لين العرض النهائي. تقرونها هنا في GitHub بدون ما تثبتون شي.

الحقيبة ما تختار لكم الفكرة ولا التقنيات. لكل قرار فيها ثلاث خيارات وتوصية، وأنتم تختارون وتكتبون ليش.

> كاتب الحقيبة طالب، وHolberton ما راجعتها ولا اعتمدتها. كلام المنتور وقواعد البرنامج يجون أول.

- **كملفات Markdown عادية:** افتحوا [الصفحة العربية](ar/02-Areas/Capstone/Capstone.md)، أو نزّلوا `capstone-0.1.0-markdown.zip` من [آخر إصدار](https://github.com/Saud-Zaid/holberton-capstone-kit/releases/latest). ملفات مستودع الكود في `03-Resources/Capstone/code/`، وأي ملف ينتهي بـ `.md.txt` شيلوا منه `.txt` لما تنسخونه.
- **مع [Stratum](https://github.com/Saud-Zaid/Stratum)** (‏1.0.0-beta.10 أو أحدث، اختياري): نزّلوا `capstone-0.1.0.stratum-pack.zip` و`capstone-0.1.0.sha256` وخلوهم جنب بعض برا الخزنة، وقولوا للوكيل: «Add this pack file» مع مسار الملف. بعدها افتحوا `02-Areas/Capstone/Capstone.md`.

هذا أول إصدار (0.1.0)، وما جربه فريق للحين. إذا لقيتوا خطأ أو شي مو واضح، افتحوا issue.

الرخصة: [MIT](LICENSE).
