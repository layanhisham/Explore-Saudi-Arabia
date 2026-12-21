# Explore Saudi Arabia

A mobile app concept that helps tourists discover places to visit in Saudi Arabia, taken through the full software engineering cycle: planning, requirements, design, prototype and test planning.

It was a team project for the Software Engineering course (CS 411) at Imam Abdulrahman Bin Faisal University, Term 1, 2024/2025. The main output is a set of four IEEE-based documents, 162 pages in total, supported by a working prototype in Java Swing and MySQL.

## Documentation

| Document | Pages | What it covers |
|---|---|---|
| [**SPMP**: Project Management Plan](docs/SPMP-Software-Project-Management-Plan.pdf) | 33 | Scope, schedule, work breakdown structure, roles, budget, risks, agile incremental process |
| [**SRS**: Requirements Specification](docs/SRS-Software-Requirements-Specification.pdf) | 38 | Interface, functional and non-functional requirements, use cases, activity diagrams |
| [**SDS**: Design Specification](docs/SDS-Software-Design-Specification.pdf) | 63 | Architecture, data flow diagrams, database design, sequence diagrams, traceability matrix |
| [**STS**: Test Plan](docs/STS-Software-Test-Plan.pdf) | 28 | Test strategy, component and integration test cases, pass/fail criteria |

Teammates' names, student IDs and signatures have been removed from these copies.

### From requirement to design

The traceability matrix links each requirement in the SRS to the design section and system component that cover it.

<img src="docs/diagrams/traceability-matrix.png" alt="Requirements traceability matrix" width="620">

### Architecture

| Layered architecture | System decomposition |
|---|---|
| ![Layered architecture](docs/diagrams/layered-architecture.png) | ![System decomposition](docs/diagrams/system-decomposition.png) |

### Database and interactions

| ER diagram | Login sequence |
|---|---|
| ![ER diagram](docs/diagrams/er-diagram.png) | ![Login sequence diagram](docs/diagrams/login-sequence.png) |

### Test planning

Each test case defines its prerequisite, procedure and expected result, including the invalid inputs.

<img src="docs/diagrams/login-test-case.png" alt="Login test case" width="620">

## My role

I was the **Software Testing Lead** in a team of five students.

Layan Almohawish

## Prototype

The design targets mobile. The prototype implements its main flows as a Java Swing application that runs on a computer.

### Screenshots

| Home | Tourist home | Find a place |
|---|---|---|
| ![Home](docs/screenshots/home.png) | ![Tourist home](docs/screenshots/tourist-home.png) | ![Find a place](docs/screenshots/find-place.png) |

| Recommended places | Admin dashboard | Add a place |
|---|---|---|
| ![Recommended places](docs/screenshots/recommended.png) | ![Admin dashboard](docs/screenshots/admin-dashboard.png) | ![Add a place](docs/screenshots/add-place.png) |

### Features

**Tourist**
- Sign in and view profile
- Find places by city and category
- View a place's image and bookmark it

**Admin**
- Sign in
- Add a place with its city, category, price range and image
- Remove a place along with its bookmarks
- Create new admin accounts

### Tech stack

Java (Swing), MySQL, JDBC, NetBeans

### Running it locally

You need JDK 17 or later, NetBeans and MySQL.

1. Create the database and load the sample data:
   ```bash
   mysql -u root < database/schema.sql
   mysql -u root < database/seed.sql
   ```
2. Put `mysql-connector-j-9.1.0.jar` in `lib/`.
3. Open the project folder in NetBeans and run it.

The app connects to `localhost:3306` as `root` with an empty password, so use it only with a local development database. On Linux, set `lower_case_table_names=1` in MySQL, because the queries mix upper and lower case in table names.

Demo accounts from the sample data:

| Role | Email | Password |
|---|---|---|
| Tourist | `tourist@example.com` | `Demo1234` |
| Admin | `admin@example.com` | `Demo1234` |

### Known limitations

This is a course prototype, and some of the documented design is not implemented:

- Bookmarks are saved, but the page for viewing them is not built.
- Search uses city and category. Budget and date are shown but not applied.
- The tourist sign-up screen exists but is not linked from the sign-in screen.
- The results table shows the city and category columns swapped.
- Passwords are stored as plain text, and the account creation queries are not parameterized.
