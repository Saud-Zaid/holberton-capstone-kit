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
| Lessons from previous cohorts | A place for the problems teams faced and how they solved them, with a lesson template and a form. No cohort lesson has arrived yet. See below. |

A decision looks like this (from D-02, communication channel):

> **Recommendation:** Discord for all tracks. Keep WhatsApp for emergencies only, because conversations get lost there.

## Lessons from previous cohorts

The page, to open in week 1 and again when you are stuck: [English](en/03-Resources/Capstone-En/Kit-11-Cohort-Lessons.md) · [العربية](ar/03-Resources/Capstone/Kit-11-Cohort-Lessons.md).

**No lesson from a previous cohort has reached us yet.** What the page holds today is notes drawn from the issue list of one public Holberton project, [Cashmire](https://github.com/ClaymeCall/holbertonschool-cashmire), and the way to send yours.

**Send a lesson** in week 12, or as soon as you solve a problem worth telling: fill in the [lesson form](https://github.com/Saud-Zaid/holberton-capstone-kit/issues/new?template=lesson.yml). One lesson per problem. You need a GitHub account. The form opens a **public** issue under your GitHub username, so leave out people's names, private links and keys, and blame no one. A team name is optional and needs every member's consent. Accepted lessons are added to the page in a later release, under the MIT license.

## Use it as plain Markdown

You only need GitHub, VS Code or any Markdown editor.

1. Read the `en/` or `ar/` folder here, or download `capstone-en-0.2.1-markdown.zip` (English) or `capstone-0.2.1-markdown.zip` (Arabic) from the [latest release](https://github.com/Saud-Zaid/holberton-capstone-kit/releases/latest).
2. Open the start page: `02-Areas/Capstone-En/Capstone-En.md` (English) or `02-Areas/Capstone/Capstone.md` (Arabic). The folder names come from the note system the kit also supports; you can ignore them.
3. The code repository files are in `03-Resources/<Capstone or Capstone-En>/code/`. Copy the ones you want into your team's repository. Files ending in `.md.txt` are stored that way so note apps do not treat them as notes; drop the `.txt` when you copy them (`AGENTS.md.txt` becomes `AGENTS.md`).
4. The templates are plain Markdown. A few lines at the top hold tags such as `<% tp.date.now("YYYY-MM-DD") %>`, which one Obsidian plugin fills in; in GitHub or VS Code, type the date and the title in their place.

## Use it with Stratum (optional)

<details>
<summary>Only if your team keeps its notes in Stratum with an AI agent</summary>

[Stratum](https://github.com/Saud-Zaid/Stratum) is a folder for notes and projects, opened in Obsidian, that an AI coding agent keeps in order. The kit installs into it as a pack. The pack adds a skill that tells the agent to create your project from the templates, ask your team each decision when it is due, record your answers, and copy the code repository files only after you say yes. The agent never chooses for the team. Ask your mentor before an AI agent works on your project code.

It needs Stratum 1.0.0-beta.10 or newer.

1. Download the pack file and its `.sha256` file from the [latest release](https://github.com/Saud-Zaid/holberton-capstone-kit/releases/latest), and keep them side by side, outside your vault:
   - English: `capstone-en-0.2.1.stratum-pack.zip` and `capstone-en-0.2.1.sha256`
   - Arabic: `capstone-0.2.1.stratum-pack.zip` and `capstone-0.2.1.sha256`
2. Ask your agent: «Add this pack file: ~/Downloads/capstone-en-0.2.1.stratum-pack.zip». Or run it yourself in the vault, a dry run first:

   ```sh
   .venv/bin/python AI-Agent/scripts/blueprint.py install ~/Downloads/capstone-en-0.2.1.stratum-pack.zip --dry-run
   .venv/bin/python AI-Agent/scripts/blueprint.py install ~/Downloads/capstone-en-0.2.1.stratum-pack.zip
   ```

   The install refuses the file if its sha256 (a fingerprint of the file) does not match the `.sha256` beside it. It writes the kit's files only under its own folders (`Templates/Capstone-En/`, `02-Areas/Capstone-En/`, `03-Resources/Capstone-En/` and `AI-Agent/skills/bp-capstone-en/`), plus Stratum's own record of the install. It never writes over a file you already have.
3. Open `02-Areas/Capstone-En/Capstone-En.md`. Kit guide 10 (`Kit-10-Stratum-Layer.md`) explains how a team shares one vault with the code repository inside it.

The Arabic and English packs can be installed side by side.

**Already have an earlier version?** Download the new pack file and its `.sha256` file, and ask your agent to update the kit with that file, or run `blueprint.py update` in place of `install`. Add `--dry-run` to see what it would change before it writes anything.

</details>

## Status

The current version is 0.2.1. Version 0.2.0 added the lessons page, its template and the form; 0.2.1 corrects one row of that page. The kit has not yet been tried with a student team. Please open an issue if something is wrong or unclear.

## License

[MIT](LICENSE). Stratum itself has its own license; see its repository.

---

## بالعربي

حقيبة لفرق طلاب Holberton في مشروع التخرج (Portfolio Project) بالترم الثالث: ١٢ أسبوع من اختيار الفكرة لين العرض النهائي. تقرونها هنا في GitHub بدون ما تثبتون شي.

الحقيبة ما تختار لكم الفكرة ولا التقنيات. لكل قرار فيها ثلاث خيارات وتوصية، وأنتم تختارون وتكتبون ليش.

> كاتب الحقيبة طالب، وHolberton ما راجعتها ولا اعتمدتها. كلام المنتور وقواعد البرنامج يجون أول.

- **دروس الدفعات السابقة:** [الصفحة هنا](ar/03-Resources/Capstone/Kit-11-Cohort-Lessons.md). ما وصلنا درس من دفعة سابقة للحين؛ اللي فيها الحين ملاحظات من مشروع واحد منشور (Cashmire) وطريقة الإرسال. في الأسبوع ١٢، أو أول ما تحلون مشكلة تستاهل، أرسلوها من [نموذج الدروس](https://github.com/Saud-Zaid/holberton-capstone-kit/issues/new?template=lesson.yml). تحتاجون حساب GitHub، والنموذج يفتح issue **عام** باسم حسابكم: لا تكتبون أسماء أشخاص ولا روابط أو مفاتيح خاصة. اسم الفريق اختياري وبموافقة كل أعضائه. اللي ينقبل ينضاف في إصدار لاحق برخصة MIT.
- **كملفات Markdown عادية:** افتحوا [الصفحة العربية](ar/02-Areas/Capstone/Capstone.md)، أو نزّلوا `capstone-0.2.1-markdown.zip` من [آخر إصدار](https://github.com/Saud-Zaid/holberton-capstone-kit/releases/latest). ملفات مستودع الكود في `03-Resources/Capstone/code/`، وأي ملف ينتهي بـ `.md.txt` شيلوا منه `.txt` لما تنسخونه.
- **مع [Stratum](https://github.com/Saud-Zaid/Stratum)** (‏1.0.0-beta.10 أو أحدث، اختياري): نزّلوا `capstone-0.2.1.stratum-pack.zip` و`capstone-0.2.1.sha256` وخلوهم جنب بعض برا الخزنة، وقولوا للوكيل: «Add this pack file» مع مسار الملف. بعدها افتحوا `02-Areas/Capstone/Capstone.md`. وإذا عندكم إصدار أقدم، نزّلوا الملفين الجديدين واطلبوا من الوكيل يحدّث الحقيبة.

الإصدار الحالي 0.2.1. إصدار 0.2.0 أضاف صفحة دروس الدفعات وقالبها ونموذج الإرسال، و0.2.1 صحح صف واحد في الصفحة. الحقيبة ما جربها فريق للحين. إذا لقيتوا خطأ أو شي مو واضح، افتحوا issue.

الرخصة: [MIT](LICENSE).
