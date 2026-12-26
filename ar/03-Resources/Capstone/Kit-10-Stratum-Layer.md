---
type: note
area: "[[Capstone]]"
tags:
  - capstone
  - guide
created: 2026-12-19
summary: "كيف تشتغل الحقيبة فوق Stratum: خزنة مشتركة للفريق وداخلها مستودع الكود المشترك، وكيف يتجاهل واحد الثاني، وقواعد مستودع الكود، والربط بين القرارات والمهام، وجلسات الوكيل."
---


# الحقيبة داخل Stratum

رجوع: [ابدأ من هنا](../../02-Areas/Capstone/Capstone.md).

## وش هو Stratum ببساطة

Stratum مجلد ملاحظات ومشاريع جاهز يرتبه وكيل ذكاء اصطناعي (Claude Code أو Codex أو Cursor أو Gemini CLI) حسب قواعد مكتوبة في ملف AGENTS.md. تغييراته تنفحص قبل الحفظ، وكل نسخة محفوظة تبقى في git وترجع. Obsidian اختياري. المصدر: github.com/Saud-Zaid/Stratum.

**الحقيبة وStratum يكملون بعض:** Stratum يعطي المكان المرتب والوكيل والفحص والنسخ، والحقيبة تقول للوكيل وش يسوي في مشروع التخرج: يسأل الفريق أسئلة القرارات، ويسجل القرارات، ويتابع ما تم وما تبقى.

## قبل ما تثبتون

> [!WARNING]
> - **النظام:** Stratum (نسخة beta) يدعم Linux وmacOS. Windows تجريبي في هالنسخة، وWindows على معالج ARM ما يشتغل للحين. الأوامر في هالملف لـ Linux وmacOS؛ في Windows بدّلوا `.venv/bin/python` بـ `.venv\Scripts\python.exe`.
> - **البيانات:** ملاحظاتكم توصل لمزود نموذج الذكاء الاصطناعي اللي يستخدمه وكيلكم. لا تحطون فيها بيانات مستخدمين حقيقيين.
> - **التكلفة:** الوكيل (Claude Code أو غيره) ممكن يحتاج اشتراك أو مفتاح مدفوع. Stratum نفسه مجاني للاستخدام غير التجاري.
> - **سياسة البرنامج:** استخدام وكيل ذكاء اصطناعي يدخل تحت قرار D-14 في [قائمة القرارات](./Kit-04-Decision-Menu.md). اسألوا المنتور.
> - **ملف الحقيبة:** نزلوا ملف الـ pack وملف sha256 حقه من صفحة Releases في مستودع الحقيبة، وخلوهم **خارج** الخزنة.

## الشكل: مستودع داخل مستودع

كل فريق عنده **مستودعين مشتركين** على GitHub، واحد داخل الثاني على الجهاز. **مستودع الخزنة خاص دائماً** لأن فيه المحاضر وإجابات المنتور واتفاقية الفريق. مستودع الكود عام أو خاص حسب D-04.

```text
team-vault/                          مستودع ١: خزنة Stratum للفريق (مشتركة)
├── AGENTS.md                        قواعد Stratum للوكيل
├── 02-Areas/Capstone/Capstone.md     صفحة البداية للحقيبة
├── 03-Resources/Capstone/           أدلة الحقيبة (تثبت كـ pack)
├── Templates/Capstone/              قوالب: قرار، محضر، تقرير أسبوعي، وقالب المشروع
├── AI-Agent/skills/bp-capstone/     تعليمات الوكيل لتشغيل الحقيبة
└── 01-Projects/<اسم-المشروع>/
    ├── <اسم-المشروع>.md             صفحة المشروع
    ├── decision-log.md              سجل القرارات
    ├── done.md / remaining.md       ما تم وما تبقى
    ├── mentor-questions.md / mentor-answers.md
    ├── research/ ideas/ meetings/
    └── code/                        مستودع ٢: كود المشروع (مشترك، git مستقل)
        ├── .stratum-project         علامة: «هذا مستودع مستقل»
        ├── AGENTS.md                قواعد الكود (تحت)
        ├── frontend/ backend/ docs/
        └── .github/workflows/
```

إذا قال المنتور «مستودع لكل جزء» (القرار D-03)، يصير داخل `code/` بدل مستودع واحد: `code/frontend/` و`code/backend/` كل واحد مستودع مستقل بعلامته.

## كيف الخزنة تتجاهل مستودع الكود

| الخيار | كيف | مزايا | عيوب |
| :--- | :--- | :--- | :--- |
| **نسخة متداخلة + سطر في gitignore (طريقة Stratum)** | أمر Stratum `project_repo.py clone <الرابط> <المجلد>` يسحب المستودع، ويحط علامة `.stratum-project`، ويضيف المجلد لـ gitignore الخزنة | تاريخين منفصلين؛ حراس Stratum يمنعون الخلط؛ أمر واحد | كل عضو يسحب الكود بأمر ثاني بعد ما يسحب الخزنة |
| git submodule | الخزنة تسجل رقم commit معين من مستودع الكود | `git clone --recurse-submodules` يسحب الاثنين مرة وحدة | حارس Stratum قبل الحفظ يبلّغ عن أي مستودع متداخل مسجل (gitlink)؛ كل تحديث للكود يحتاج commit في الخزنة؛ المبتدئ يضيع في «detached HEAD» |
| نسخة متداخلة بدون ignore | `git clone` عادي داخل الخزنة | ما فيه شي جديد | `git add -A` في الخزنة يسجل المستودع بالغلط كـ gitlink؛ فحص Stratum (doctor) يبلّغ عنه |

**التوصية: الأول.** هو الطريقة اللي Stratum مبني عليها، وما يحتاج أي تعديل فيه. Stratum يسمي مستودع الكود في العلامة `level: 3` (مشروع كود).

**مرة وحدة للفريق:** أول عضو يسحب الكود بالأمر هذا، وإذا طبع الأمر «marker written: commit it in the project»، يحفظ ملف `.stratum-project` في مستودع الكود ويرفعه. الباقين يسحبونه جاهز. المسار لازم يكون نفسه عند الكل: `01-Projects/<اسم-المشروع>/code`.

## قواعد مستودع الكود (AGENTS.md حقه)

أمر Stratum `project_repo.py new` يكتب AGENTS.md لمستودع جديد، لكن `clone` ما يكتبه لمستودع موجود. أضيفوا هذا الملف لمستودع الكود مرة وحدة (بالإنجليزي، لأن ملفات الوكيل إنجليزية)، وعدلوا اللي بين {} حسب قراراتكم:

```markdown
# AGENTS.md: {project-name} code repository

This folder is its own git repository inside the team's Stratum vault. Only this file and this
repository's git apply here. Edit, stage, commit and push only in this repository. For a change
in the vault (decisions, done, remaining, research), stop and ask the user to start a session
at the vault root.

The team kit is at ../../../03-Resources/Capstone/ (read only from here).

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

سكربت الفحص وقوالب الـ PR والـ issue في [القوالب](./Kit-08-Templates.md).

**فحوصات Stratum ما توصل هنا:** أدوات الخزنة تتخطى مستودع الكود، فالفحص قبل الحفظ (الأسرار، الـ frontmatter) ما يشتغل عليه. عوضوه في CI: فعّلوا secret scanning في GitHub، أو أضيفوا gitleaks لملف ci.yml.

## الربط بين القرارات والمهام

- **المهام تعيش في مستودع الكود** (issues في GitHub Projects). هي المرجع.
- **قرارات الفريق تعيش في الخزنة** (`decision-log.md`)، كل قرار برقم DR-n.
- **القرارات التقنية** (المصادقة، التقنيات، الاستضافة) تصير ADR في `code/docs/adr/` لأن المقيّم يقرأ مستودع الكود، والسجل في الخزنة يربط لها.
- **issue ← قرار:** في وصف الـ issue: `Refs DR-7` مع رابط ملف السجل في مستودع الخزنة على GitHub.
- **قرار ← issues:** تحت كل قرار في السجل: «المهام: #12، #13».
- **PR ← issue:** `Closes #12` يقفل المهمة تلقائياً عند الدمج.
- **ما تبقى:** `remaining.md` يربط كل أسبوع بـ milestone أو iteration في GitHub Projects، مو قائمة مهام مكررة.
- **ما تم:** `done.md` كل نهاية أسبوع: روابط الـ PRs المدموجة والنشر.

## عضو جديد: كيف يسحب الاثنين

قولوا للوكيل خطوة خطوة، أو نفذوها:

1. يسحب خزنة الفريق: `git clone <رابط-الخزنة> team-vault`، ثم `cd team-vault` و`./setup.sh` (على Windows: `setup.ps1`).
2. يفتح الوكيل في `team-vault`. ملف الإعداد `AI-Agent/owner.md` معبأ من الفريق (تحت)، فما يحتاج يجاوب أسئلة الإعداد.
3. يسحب مستودع الكود في مكانه: `.venv/bin/python AI-Agent/scripts/project_repo.py clone <رابط-الكود> 01-Projects/<اسم-المشروع>/code`.
4. يتأكد: `.venv/bin/python AI-Agent/scripts/project_repo.py doctor` ما يطلع تحذير.
5. يشغل المشروع حسب README مستودع الكود.

## الخزنة المشتركة: قواعد الاستخدام

خزنة Stratum مصممة لشخص واحد. الفريق يقدر يشاركها بهذي القواعد:

- **ملف الإعداد واحد للفريق:** `AI-Agent/owner.md` فيه سطر اسم واحد. اكتبوا فيه اسم الفريق، ولغة الرد المشتركة، و`push without asking: yes`، و`backup remote` = رابط مستودع الخزنة.
- **اسحب قبل، وارفع بعد:** كل عضو يسوي `git pull` قبل ما يبدأ الوكيل، والوكيل يرفع بعد كل مهمة.
- **سجلات Stratum الداخلية:** ملفات `AI-Agent/state/*.sqlite3` إذا كتب فيها جهازين ثم تزامنوا، يصير تعارض ما ينحل تلقائياً (دليل Stratum، قسم «Syncing the vault between devices»). فإذا طلع تعارض فيها، **وقفوا** واطلبوا من الوكيل يشرح قبل أي حل.
- **الكتابة في ملفات الفريق:** ملف لكل اجتماع وتقرير، بدل ملف واحد يكتب فيه الكل، يقلل التعارض.

هذي القواعد حل مؤقت. التعديلات اللي تخلي Stratum يدعم الفرق مكتوبة كمقترح للمشرف.

## جلسة الوكيل: في الخزنة أو في الكود

| بدأت الجلسة في | يقرأ | يعدل ويحفظ في | إذا طلبت شي في المكان الثاني |
| :--- | :--- | :--- | :--- |
| جذر الخزنة | AGENTS.md الخزنة + مهارة bp-capstone | الخزنة فقط: القرارات، ما تم، ما تبقى، البحث، المحاضر | يوقف ويقول: «ابدأ جلسة داخل مجلد code» |
| مجلد `code/` | AGENTS.md الكود (يغلب) | مستودع الكود فقط: الكود، docs، الـ PRs | يوقف ويقول: «ابدأ جلسة في جذر الخزنة» |

هذي قاعدة «مستودع بيت واحد» في Stratum: كل جلسة تحفظ في المستودع اللي بدأت فيه.

## كيف يستخدم الوكيل الحقيبة (في الخزنة)

1. **البداية:** «نبدأ مشروع التخرج» ← ينشئ مجلد المشروع من قوالب `Templates/Capstone/`، ويسأل أسئلة المسار الخمسة، ويسجل المسار.
2. **القرارات:** كل أسبوع يشوف القرارات اللي موعدها جا ([قائمة القرارات](./Kit-04-Decision-Menu.md))، ويعرض لكل قرار الهدف والفايدة والخيارات الثلاثة والتوصية، **ويسأل الفريق**. ما يقرر عنهم.
3. **التسجيل:** بعد الجواب يكتب سجل القرار (المختار، مين قرر، وليش) ويحفظ.
4. **المتابعة:** نهاية الأسبوع يقارن المخرجات بـ remaining.md، ويحدث done.md بالروابط، ويذكّر ببنود بوابة الامتثال المستحقة.
5. **الحدود:** ما يغير بوابة الامتثال، ما يعتمد قرار بدون جواب الفريق، ما يكتب أسرار، وأي رسالة للمنتور يكتبها مسودة للفريق.

## تثبيت الحقيبة وتحديثها

الحقيبة توصل كـ blueprint pack: ملف `capstone-<version>.stratum-pack.zip` مع ملف sha256. ملفات مستودع الكود (CI، فحص الامتثال، AGENTS.md) داخل نفس الـ pack في `03-Resources/Capstone/code/`، والوكيل ينسخها لمستودعكم بموافقتكم. نزلوا الملفين مع بعض: بدون ملف sha256 التثبيت ما يتأكد من الملف. أحد أعضاء الفريق يقول للوكيل في الخزنة: «أضف هذا الـ pack: <المسار>». الأمر يجرب أول بدون كتابة، بعدها يثبت ويحفظ، والباقين يسحبونه بـ `git pull`. الـ pack يكتب فقط في `Templates/Capstone/` و`02-Areas/Capstone/` و`03-Resources/Capstone/` ومجلد مهارته، وما يلمس مجلد مشروعكم.

التحديث: عضو واحد يقول للوكيل «حدّث الـ capstone pack بهالملف»، يرفع، والباقين يسحبون. انتبهوا لأربع أشياء:

- إذا أنتم والحقيبة غيرتوا نفس الأسطر، التحديث يوقف وما يكتب شي. الحل الوحيد `--keep <الملف>`: تحتفظون بنسختكم، وهالملف ما عاد يجيه تحديث من الحقيبة.
- ملف حذفتوه من الحقيبة يبقى محذوف.
- تصحيح في قالب ما يوصل للملفات اللي أنشأتوها منه قبل (سجل القرارات، المحاضر). ملاحظات الإصدار تقول إذا تحتاجون تعديل يدوي.
- اقرأوا ناتج التجربة (`--dry-run`) قبل التحديث، خصوصاً أي تغيير في ملف تعليمات الوكيل `bp-capstone`.

**تنبيه:** Stratum في مرحلة beta، والأوامر ممكن تتغير لين نسخة 1.0 (متوقعة فبراير 2027 حسب README حقه). إذا ترمكم يمتد بعد هالتاريخ، [توصية] ثبتوا نسخة وحدة للترم، وحدّثوا بين المراحل.

## بدون Stratum

كل إصدار فيه ملف zip عادي ثاني بالملفات كـ Markdown لهالحالة.

الحقيبة Markdown عادي. فريق ما يستخدم Stratum ينسخ المجلد في `docs/` بمستودع الكود ويشتغل يدوي ([ابدأ من هنا](../../02-Areas/Capstone/Capstone.md)).
