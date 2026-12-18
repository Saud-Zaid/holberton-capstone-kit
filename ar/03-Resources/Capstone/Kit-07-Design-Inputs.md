---
type: note
area: "[[Capstone]]"
tags:
  - capstone
  - guide
created: 2026-12-19
summary: "مدخلات التصميم للأسابيع ٣–٤ مع أمثلة معبأة: user story، جدول تتبع، ADR، مقطع OpenAPI، ومخططات ER وsequence بـ Mermaid."
---


# مدخلات التصميم بأمثلة

رجوع: [ابدأ من هنا](../../02-Areas/Capstone/Capstone.md).

كل قسم فيه **سوّوا هذا** (المطلوب) و**اقرأ أكثر** (اختياري). الأمثلة لتطبيق افتراضي لحجز غرف الدراسة في مكتبة. بدّلوا المحتوى بفكرتكم.

## من القصة إلى الكود

الترتيب اللي يمشي فيه التصميم:

1. user stories مع شروط قبول.
2. story map: أي قصص في الهيكل الأدنى، وأيها لاحقاً.
3. Figma للقصص.
4. مخطط ER من الأسماء في القصص (مستخدم، غرفة، حجز).
5. endpoints من الأفعال في القصص (يحجز، يلغي، يعرض).
6. sequence diagram للمسار الرئيسي.
7. جدول تتبع يربطها كلها.

## user story

**سوّوا هذا:** كل قصة بصيغة «كـ {دور}، أبي {فعل}، عشان {فايدة}»، ومعها ٢–٤ شروط قبول بصيغة Given/When/Then.

```text
US-01: حجز غرفة
كطالب، أبي أحجز غرفة دراسة لساعة محددة، عشان أضمن مكان قبل الامتحان.

شروط القبول:
- Given أنا مسجل دخول، When أختار غرفة فاضية وساعة، Then ينحفظ الحجز ويظهر في «حجوزاتي».
- Given الغرفة محجوزة في نفس الساعة، When أحاول أحجزها، Then تظهر رسالة «الغرفة محجوزة» وما ينحفظ شي.
- Given ما أنا مسجل دخول، When أفتح صفحة الحجز، Then ينقلني لتسجيل الدخول.
```

**اقرأ أكثر:** Jeff Patton، User Story Mapping؛ صيغة Given/When/Then من Behaviour-Driven Development.

## الهيكل الأدنى (walking skeleton)

**سوّوا هذا:** أصغر نسخة تمر بكل الطبقات (واجهة ← خادم ← قاعدة) ومنشورة. في المثال: صفحة تعرض قائمة الغرف من القاعدة. تكون جاهزة نهاية الأسبوع ٥، وبعدها كل ميزة تنبني عليها.

**اقرأ أكثر:** Alistair Cockburn، Crystal Clear (المصطلح منه).

## Figma

**سوّوا هذا:**

- المكونات المشتركة أول (زر، حقل، بطاقة، رسالة خطأ) **بحالاتها**: عادي، تحميل، فارغ، خطأ، معطّل. الشاشات تُبنى منها.
- كل شاشة اسمها رقم القصة: «US-01 حجز غرفة».
- ممنوع لقطات شاشة أو صفحات مولدة (شرط الأسبوع ٣). الذكاء الاصطناعي مسموح للـ mockups المبدئية فقط.

## مخطط ER

```mermaid
erDiagram
    USER ||--o{ BOOKING : makes
    ROOM ||--o{ BOOKING : has
    USER {
        int id PK
        string email UK
        string password_hash
        string role
    }
    ROOM {
        int id PK
        string name
        int capacity
    }
    BOOKING {
        int id PK
        int user_id FK
        int room_id FK
        datetime starts_at
        datetime ends_at
    }
```

## مقطع OpenAPI

```yaml
openapi: 3.1.0
info:
  title: Study Rooms API
  version: 0.1.0
paths:
  /bookings:
    post:
      summary: Create a booking (US-01)
      security:
        - cookieAuth: []
      requestBody:
        required: true
        content:
          application/json:
            schema:
              type: object
              required: [room_id, starts_at, ends_at]
              properties:
                room_id: { type: integer }
                starts_at: { type: string, format: date-time }
                ends_at: { type: string, format: date-time }
      responses:
        "201": { description: Booking created }
        "401": { description: Not logged in }
        "409": { description: Room already booked for this time }
components:
  securitySchemes:
    cookieAuth:
      type: apiKey
      in: cookie
      name: session
```

## sequence diagram

```mermaid
sequenceDiagram
    actor S as Student
    participant FE as Frontend
    participant API as API server
    participant DB as Database
    S->>FE: Pick room and hour
    FE->>API: POST /bookings
    API->>API: Check session
    API->>DB: Overlapping booking?
    alt Room is free
        DB-->>API: none
        API->>DB: INSERT booking
        API-->>FE: 201 Created
        FE-->>S: Booking confirmed
    else Room is taken
        DB-->>API: found
        API-->>FE: 409 Conflict
        FE-->>S: Room already booked
    end
```

## جدول التتبع

**سوّوا هذا (مسار قياسي وفوق):** صف لكل قصة، ٤ روابط (Q-TRC-1).

| القصة | شاشة Figma | endpoint | اختبار | issue |
| :--- | :--- | :--- | :--- | :--- |
| US-01 حجز غرفة | رابط إطار «US-01» | POST /bookings | test_create_booking، test_booking_conflict | #12 |
| US-02 إلغاء حجز | رابط إطار «US-02» | DELETE /bookings/{id} | test_cancel_own_booking | #13 |

المسار الأساسي يكتفي بعمود القصة والـ issue.

## ADR

**سوّوا هذا:** ADR لكل قرار تقني كبير، في مجلد docs/adr، ملف لكل قرار. القالب في [قالب القرار](./Kit-05-Decision-Record-Template.md). مثال مختصر:

```markdown
# ADR-002: Session cookies for authentication

Status: accepted (2027-01-12)
Context: Web-only app, team new to auth, must write auth ourselves (C-05).
Options: session cookie; JWT with refresh.
Decision: Server-side sessions stored in the database, httpOnly + Secure cookie.
Consequences: Easy logout and revocation; needs a sessions table; a mobile app later would need a token endpoint.
```

## C4

**سوّوا هذا في الأسبوع ٣:** المستوى ١ (النظام ومستخدموه والأنظمة الخارجية) والمستوى ٢ (الواجهة، الخادم، القاعدة، الخدمات الخارجية). المستوى ٣ اختياري بعد ما يستقر الكود.

**اقرأ أكثر:** c4model.com.

## البيانات الوهمية (mocks)

مسموحة للواجهة على فرعها **لين يندمج الـ endpoint الحقيقي**. بعدها تنحذف. الفرع الرئيسي ما يدخله إلا اتصال بالـ API الحقيقي (C-14). عشان الواجهة ما تنتظر، اتفقوا على شكل الـ API في OpenAPI أول، وبعدين كل طرف يشتغل.
