---
type: note
area: "[[Capstone-En]]"
tags:
  - capstone-en
  - guide
created: 2026-12-19
summary: "Design inputs for weeks 3–4 with filled-in examples: user story, traceability table, ADR, OpenAPI snippet, and ER and sequence diagrams in Mermaid."
---


# Design inputs with examples

Back: [Start here](../../02-Areas/Capstone-En/Capstone-En.md).

Each section has **Do this** (required) and **Read more** (optional). The examples are for a sample app that books study rooms in a library. Replace the content with your own idea.

## From story to code

The order design follows:

1. User stories with acceptance criteria.
2. Story map: which stories go in the walking skeleton, and which come later.
3. Figma for the stories.
4. ER diagram from the nouns in the stories (user, room, booking).
5. Endpoints from the verbs in the stories (book, cancel, view).
6. Sequence diagram for the main path.
7. A traceability table that links them all.

## user story

**Do this:** Write each story as "As a {role}, I want {action}, so that {benefit}", with 2–4 acceptance criteria in Given/When/Then form.

```text
US-01: Book a room
As a student, I want to book a study room for a specific hour, so that I am sure of a place before the exam.

Acceptance criteria:
- Given I am logged in, When I pick a free room and an hour, Then the booking is saved and shows in "My bookings".
- Given the room is booked at the same hour, When I try to book it, Then the message "Room already booked" shows and nothing is saved.
- Given I am not logged in, When I open the booking page, Then it sends me to the login page.
```

**Read more:** Jeff Patton, User Story Mapping; the Given/When/Then form comes from Behaviour-Driven Development.

## Walking skeleton

**Do this:** The smallest version that passes through every layer (frontend → server → database) and is deployed. In the example: a page that shows the list of rooms from the database. It is ready by the end of week 5, and every feature after that is built on it.

**Read more:** Alistair Cockburn, Crystal Clear (the term comes from it).

## Figma

**Do this:**

- Shared components first (button, field, card, error message) **with their states**: normal, loading, empty, error, disabled. Screens are built from them.
- Name each screen with its story number: "US-01 Book a room".
- No screenshots or generated pages (week 3 requirement). AI is allowed for early mockups only.

## ER diagram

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

## OpenAPI snippet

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

## Traceability table

**Do this (Standard track and above):** One row per story, 4 links (Q-TRC-1).

| Story | Figma screen | endpoint | Test | issue |
| :--- | :--- | :--- | :--- | :--- |
| US-01 Book a room | Link to frame "US-01" | POST /bookings | test_create_booking, test_booking_conflict | #12 |
| US-02 Cancel a booking | Link to frame "US-02" | DELETE /bookings/{id} | test_cancel_own_booking | #13 |

The Basic track only needs the story column and the issue column.

## ADR

**Do this:** An ADR for each major technical decision, in the docs/adr folder, one file per decision. The template is in [Decision template](./Kit-05-Decision-Record-Template.md). A short example:

```markdown
# ADR-002: Session cookies for authentication

Status: accepted (2027-01-12)
Context: Web-only app, team new to auth, must write auth ourselves (C-05).
Options: session cookie; JWT with refresh.
Decision: Server-side sessions stored in the database, httpOnly + Secure cookie.
Consequences: Easy logout and revocation; needs a sessions table; a mobile app later would need a token endpoint.
```

## C4

**Do this in week 3:** Level 1 (the system, its users and external systems) and Level 2 (frontend, server, database, external services). Level 3 is optional once the code is stable.

**Read more:** c4model.com.

## Mock data (mocks)

Allowed for the frontend on its branch **until the real endpoint is merged**. After that, delete them. The main branch only accepts a connection to the real API (C-14). So the frontend does not wait, agree on the API shape in OpenAPI first, and then each side works on its part.
