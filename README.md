<div align="center">

<img src="assets/banner.jpg" width="100%" alt="Explore Saudi Arabia: from an idea to a product ready to build.">

<h3>A mobile app concept that turns a budget, a city and a date into places worth visiting in Saudi Arabia.</h3>

<img src="https://img.shields.io/badge/Focus-Product%20Management-2F7D53" alt="Focus"> <img src="https://img.shields.io/badge/Process-Agile%20Incremental-3D6B58" alt="Process"> <img src="https://img.shields.io/badge/Docs-IEEE--based-00629B?logo=ieee&logoColor=white" alt="Docs"> <img src="https://img.shields.io/badge/Platform-Mobile%20concept-6FA287" alt="Platform"> <img src="https://img.shields.io/badge/Prototype-Java%20Swing-E76F00?logo=openjdk&logoColor=white" alt="Prototype"> <img src="https://img.shields.io/badge/Database-MySQL-4479A1?logo=mysql&logoColor=white" alt="Database"> <img src="https://img.shields.io/badge/Aligned%20with-Vision%202030-B8954F" alt="Vision 2030">

</div>

---

## Overview

### The problem

More people are visiting Saudi Arabia, but planning a trip is still hard. Information is scattered, new attractions open quickly, and visitors who don't speak Arabic face a language barrier.

### The product

Explore Saudi Arabia asks a few quick questions (category, city, budget and dates) and answers with suggested places. Tourists save the ones they like, and admins keep the content up to date.

### Who it serves

| User | What they need | What the product gives them |
|---|---|---|
| **Tourist** | A simple way to decide where to go within a budget | Guided search, suggested places and bookmarks |
| **Admin** | Control over what tourists see | Tools to add and remove places and create admin accounts |

## Product scope

| In scope | Out of scope |
|---|---|
| Riyadh, Jeddah and the Eastern Province | Small and rural areas |
| Search by category, city, budget and dates | Visa applications |
| Suggested places and bookmarks | |
| Admin content management | |

**What success looks like**

- An interface that is easy to use and works across devices
- Accurate, up-to-date information about places
- Filtering that works by destination and budget
- Admins who can manage places and users on their own

## Product walkthrough

### 1 · One app, two roles
Tourists and admins start from the same screen, then each follows their own path.

<img src="assets/ui-01-sign-in.jpg" width="100%" alt="Role selection and sign-in screens, annotated">

### 2 · Planning a trip
The home screen leads to one short form instead of a long search.

<img src="assets/ui-02-plan-a-trip.jpg" width="100%" alt="Tourist home and find place screens, annotated">

### 3 · Discovering and saving
Suggestions are visual, and saving a place takes one tap.

<img src="assets/ui-03-discover-and-save.jpg" width="100%" alt="Recommended places and bookmark screens, annotated">

### 4 · Behind the scenes
Admins work with fixed lists, so the data stays consistent and searchable.

<img src="assets/ui-04-admin.jpg" width="100%" alt="Admin dashboard and add place screens, annotated">

All 14 screens are in [UI Designs](docs/05-UI-Designs.pdf).

## How the project was managed

### Process

The team followed an agile incremental model, moving from one reviewed deliverable to the next.

```mermaid
flowchart LR
  A[Proposal] --> B[Management plan] --> C[Requirements] --> D[Design] --> E[Prototype] --> F[Test plan] --> G[Presentation]
```

### Milestones

| Deliverable | Question it answers | Delivered |
|---|---|---|
| Project proposal | Why build this? | 12 Sep 2024 |
| Management plan (SPMP) | How will we run it? | 19 Oct 2024 |
| Requirements (SRS) | What must it do? | 9 Nov 2024 |
| Design (SDS) | How will it work? | 30 Nov 2024 |
| Test plan (STS) | How will we check it? | 7 Dec 2024 |

### Risks identified

| Risk | How the plan handles it |
|---|---|
| Requirements change and affect the schedule | Impact is assessed, then approved through a change control process |
| Costs grow beyond the estimate | A contingency budget and regular re-estimates |
| A member leaves or can't finish a task | The team lead reassigns the work |
| Defects are found late | Reviews at each milestone and testing at several levels |

### Challenges and what we changed

| Challenge | What we did |
|---|---|
| Different lecture and exam schedules | Shared calendar and regular planning sessions |
| Overlapping responsibilities | Defined each role clearly and revisited it often |
| Different levels of experience | Ran sessions to teach each other |

## From requirement to test

Each requirement is linked to the screen that delivers it and, where one was written, to its test case.

| Requirement | User | Screen | Test case |
|---|---|---|---|
| Sign in | Both | Sign in | `Log_in_01` |
| Create account | Both | Create account | `Create_account_01` |
| Add a place | Admin | Add new place | `Add_place_01` |
| Remove a place | Admin | Remove place | `Remove_place_01` |
| Find a place by preferences | Tourist | Find place | `Find_place_01` |
| View recommendations | Tourist | Recommended places | `Find_place_01` |
| Save and browse bookmarks | Tourist | Bookmark page | Not written |

**Example: `Log_in_01`**

| Input | Expected result |
|---|---|
| Correct email and password | Signed in and taken to the home page |
| Empty email or empty password | "Some fields is empty" |
| Wrong email or wrong password | "Incorrect email or password" |

The test plan defines the cases and their expected results. Formal test execution was not part of the project.

## Quality targets

| Area | Target |
|---|---|
| **Performance** | Interface actions within 2 seconds, suggestions within 5 seconds |
| **Reliability** | Available 24/7, with recovery within 1 hour |
| **Security** | Encrypted user data and role-based access |
| **Usability** | Simple screens, clear feedback and error messages |

## System design

### Architecture

```mermaid
flowchart LR
  T([Tourist]) --> UI
  A([Admin]) --> UI
  UI[User interface layer] <--> S[Application services layer<br/>Java] <--> D[(Data layer<br/>MySQL)]
```

### Data model

```mermaid
erDiagram
  TOURIST ||--o{ BOOKMARK : creates
  PLACE ||--o{ BOOKMARK : "is saved in"
  ADMIN ||--o{ PLACE : manages
  TOURIST {
    int Tourist_ID PK
    string First_Name
    string Last_Name
    string Email
  }
  PLACE {
    int Place_ID PK
    string Name
    string City
    string Category
    string Price_Range
    int Admin_ID FK
  }
  BOOKMARK {
    int Bookmark_ID PK
    int Tourist_ID FK
    int Place_ID FK
  }
  ADMIN {
    int Admin_ID PK
    string First_Name
    string Last_Name
    string Email
  }
```

## Project documents

| # | Document | Pages |
|---|---|---|
| 1 | [Project Proposal](docs/01-Project-Proposal.pdf) | 4 |
| 2 | [Project Management Plan (SPMP)](docs/02-Project-Management-Plan-SPMP.pdf) | 33 |
| 3 | [Requirements Specification (SRS)](docs/03-Requirements-Specification-SRS.pdf) | 38 |
| 4 | [Design Specification (SDS)](docs/04-Design-Specification-SDS.pdf) | 63 |
| 5 | [UI Designs](docs/05-UI-Designs.pdf) | 14 |
| 6 | [Status Report](docs/06-Status-Report.pdf) | 3 |
| 7 | [Test Plan (STS)](docs/07-Test-Plan-STS.pdf) | 28 |
| 8 | [Final Presentation](docs/08-Presentation.pdf) | 34 |

Teammates' names, student IDs and signatures have been removed from these copies.

## Prototype

The main flows were built as a Java Swing and MySQL prototype that runs on a computer. The code is in [`src`](src) and the database scripts are in [`database`](database).

<details>
<summary><b>Run it locally</b></summary>

<br>

You need JDK 17 or later, NetBeans and MySQL.

1. Run `database/schema.sql`, then `database/seed.sql`.
2. Put `mysql-connector-j-9.1.0.jar` in `lib/`.
3. Open the project folder in NetBeans and run it.

The app connects to `localhost:3306` as `root` with an empty password, so use a local development database only. On Linux, set `lower_case_table_names=1` in MySQL.

| Role | Email | Password |
|---|---|---|
| Tourist | `tourist@example.com` | `Demo1234` |
| Admin | `admin@example.com` | `Demo1234` |

</details>

<details>
<summary><b>What the prototype doesn't cover yet</b></summary>

<br>

- Bookmarks are saved, but the page for viewing them is not built.
- Search uses city and category. Budget and date are shown but not applied.
- The tourist sign-up screen is not linked from the sign-in screen.
- The results table shows the city and category columns swapped.
- Passwords are stored as plain text, and the account creation queries are not parameterized.

</details>

## My role

I was the **Software Testing Lead** in a team of five. The team worked together on every deliverable.

This was a course project for Software Engineering (CS 411) at Imam Abdulrahman Bin Faisal University, Term 1, 2024/2025.

---

<div align="center">

**Layan Almohawish** · AI & Machine Learning
[LinkedIn](https://www.linkedin.com/in/layan-almohawish-269461199)

</div>
