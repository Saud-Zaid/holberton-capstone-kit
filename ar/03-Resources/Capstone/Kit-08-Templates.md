---
type: note
area: "[[Capstone]]"
tags:
  - capstone
  - guide
created: 2026-12-19
summary: "قوالب جاهزة للفريق: اتفاقية الفريق، أسئلة المنتور مع افتراضيات، محضر اجتماع، stand-up، تقرير أسبوعي، سجل مخاطر، قوالب GitHub، وفحص الامتثال الآلي."
---


# القوالب

رجوع: [ابدأ من هنا](../../02-Areas/Capstone/Capstone.md). انسخوا القالب، وبدلوا كل {..}.

## اتفاقية الفريق

مبنية على Team Expectations Agreement من Oakley وزملائه (2004) وعلى ميثاق الفريق في قالب McMaster للمشاريع الختامية. الفكرة: توقعات **بأرقام** تتفقون عليها قبل ما تصير مشكلة.

```markdown
## اتفاقية فريق {اسم الفريق}

التاريخ: {YYYY-MM-DD}. الأعضاء: {الأسماء}. المسار: {أساسي | قياسي | متقدم}.

### الوقت والتواصل
- كل عضو يشتغل {١٥} ساعة على الأقل في الأسبوع (وفي الفترات المخفضة: {٩}).
- الرد على رسائل الفريق خلال {١٢} ساعة في أيام الدراسة.
- stand-up مكتوب كل يوم قبل الساعة {١٠ مساءً}.
- الاجتماع الأسبوعي يوم {الأحد} الساعة {٨ مساءً}، والغياب يُبلّغ قبلها بـ {٢٤} ساعة.

### العمل
- كل عضو يفتح {٢} PR على الأقل في الأسبوع من الأسبوع ٥.
- مراجعة PR خلال {٢٤} ساعة من الطلب.
- لا دمج بدون مراجعة عضو ثاني.
- سياسة الذكاء الاصطناعي: {قرار D-14}.

### القرارات
- القرارات بـ {الإجماع، وإذا ما صار: الأغلبية}.
- كل قرار يتسجل في سجل القرارات.

### إذا صار خلاف أو تقصير
1. حوار مباشر مع العضو خلال {٤٨} ساعة.
2. إذا تكرر: نقاش في الاجتماع الأسبوعي ويُكتب في المحضر.
3. إذا تكرر مرة ثالثة: نبلّغ المنتور.

### إذا غاب عضو أو انسحب
- منطقته ينقلها المراجع الثاني لها (D-12).
- نرجع مسار أو نشيل ميزات حسب «وش تشيلون أول».

التوقيعات: {كل عضو يكتب اسمه والتاريخ}
```

راجعوا الاتفاقية نهاية الأسبوع ٤ ونهاية الأسبوع ٨.

## أسئلة المنتور الأولى

أرسلوها الأسبوع ١. هذي أسئلة لأن شروط البرنامج ما تجاوبها؛ كل الافتراضيات تحت **تخمين منّا**، مو معلومة عن البرنامج. لكل سؤال **افتراضي** تمشون عليه لين يجي الرد، وسجلوا الرد في ملف إجابات.

| رقم | السؤال | الافتراضي لين يرد |
| :-: | :--- | :--- |
| MQ-01 | مستودع واحد أو مستودعين للواجهة والخادم؟ | مستودع واحد بمجلدات |
| MQ-02 | فيه أداة إدارة مشروع مطلوبة؟ | GitHub Projects |
| MQ-03 | فيه سلّم تقييم (rubric) بأوزان؟ | أوزان متساوية لكل المخرجات |
| MQ-04 | الجدول ينزاح مع الإجازات الرسمية؟ | ما ينزاح؛ نخطط سعة مخفضة |
| MQ-05 | وش سياسة الذكاء الاصطناعي؟ | مسموح للمساعدة، وكل عضو يشرح كوده |
| MQ-06 | كيف تقيسون مساهمة كل عضو؟ | سجل GitHub (commits وPRs ومراجعات) |
| MQ-07 | بأي شكل نرسل التحديث الأسبوعي؟ | التقرير الأسبوعي تحت |
| MQ-08 | وش صيغة البوستر والعرض والمدة؟ | [افتراض] بوستر A1، عرض ١٠ دقائق + ٥ أسئلة؛ ما عندنا مصدر |
| MQ-09 | المستودع لازم يكون عام أو خاص؟ | عام مع ruleset |

## إجابات المنتور

| رقم | التاريخ | الرد كما قاله | وش تغير عندنا | القرار المرتبط |
| :-: | :--- | :--- | :--- | :--- |
| MQ-{n} | {تاريخ} | {الرد} | {مثلاً: غيرنا D-03} | DR-{n} |

## محضر اجتماع

```markdown
## اجتماع {YYYY-MM-DD}، الأسبوع {n}

الحضور: {أسماء}. الغياب: {أسماء وسبب}.

### وش خلصنا من آخر اجتماع
- {عنصر} (#{issue})

### العوائق
- {عائق}: {مين يحله} قبل {متى}

### القرارات
- DR-{n}: {عنوان}

### المهام الجديدة
| المهمة | المسؤول | الموعد |
| :--- | :--- | :--- |
```

## stand-up مكتوب

ثلاث أسطر في قناة stand-up:

```text
أمس: {وش خلصت، مع رقم الـ issue أو PR}
اليوم: {وش بشتغل عليه}
عائق: {لا يوجد | وش يوقفني ومين يقدر يساعد}
```

## التقرير الأسبوعي

```markdown
## تقرير الأسبوع {n} ({التاريخ})

- المخرج المطلوب هذا الأسبوع: {من جدول الشروط} — الحالة: {مكتمل | جزئي | متأخر}
- رابط الدليل: {PR، رابط Figma، رابط النشر}
- بوابة الامتثال: {كلها نجاح | البند C-xx رسوب، والحل: ...}
- أهم مشكلة: {..}
- خطة الأسبوع الجاي: {..}
```

## سجل المخاطر

| رقم | الخطر | الاحتمال | الأثر | الحل المسبق | المسؤول |
| :-: | :--- | :-: | :-: | :--- | :--- |
| R-01 | عضو يغيب أو ينسحب | متوسط | عالي | مراجع ثاني لكل منطقة؛ كل عضو يلمس الواجهة والخادم | {اسم} |
| R-02 | فترة إجازة أو رمضان تقلل الساعات | عالي | متوسط | تقديم العمل الثقيل؛ خطة سعة مخفضة (D-17) | {اسم} |
| R-03 | الخطة المجانية للاستضافة تتغير أو تنام | متوسط | متوسط | نشر بديل جاهز؛ فيديو للعرض | {اسم} |
| R-04 | أداة ممنوعة تدخل بالغلط | منخفض | عالي جداً | فحص آلي في CI (Q-TRC-2) | {اسم} |
| R-05 | النطاق يكبر | عالي | عالي | قائمة «خارج النطاق» وترتيب «وش تشيلون أول» | {اسم} |

## قوالب GitHub

ملف .github/ISSUE_TEMPLATE/story.yml:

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

ملف .github/pull_request_template.md:

```markdown
Closes #

What changed:

How I tested it:

- [ ] Tests pass locally
- [ ] OpenAPI updated (if an endpoint changed)
- [ ] ER diagram updated (if the schema changed)
- [ ] No banned tool added
```

## فحص الامتثال الآلي

سكربت يوقف الـ CI إذا دخلت أداة ممنوعة (Q-TRC-2). يفحص ملفات الاعتماديات **والاستيرادات** (لأن حزمة firebase وحدة فيها أجزاء مسموحة وممنوعة). عدلوا القائمة حسب نسختكم من الشروط.

ملف scripts/check_banned.sh:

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

ملف .github/workflows/compliance.yml:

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

**حدود الفحص:** يمسك الأخطاء الشائعة، مو كل شي. ملاحظة: supabase-js ممنوع لأنه يستخدم Supabase Auth والـ REST التلقائي؛ استخدام Supabase **كقاعدة فقط** يكون عبر رابط Postgres عادي من خادمكم، وهذا ما يمسكه الفحص لأنه مسموح.

## docker compose للقاعدة

ملف docker-compose.yml (D-10):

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

كلمة المرور هنا للتطوير المحلي فقط. كلمات مرور النشر في متغيرات البيئة عند الاستضافة، مو في المستودع.
