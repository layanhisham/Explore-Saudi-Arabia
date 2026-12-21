# Explore Saudi Arabia

A Java desktop application that helps tourists find places to visit in Saudi Arabia by city and category, with a separate admin side for managing the places. It was a team project for the Software Engineering course (CS 411) at Imam Abdulrahman Bin Faisal University, Term 1, 2024/2025.

The project covers the full software engineering cycle: project planning, requirements, design, implementation and test planning.

## Screenshots

| Home | Tourist home | Find a place |
|---|---|---|
| ![Home](docs/screenshots/home.png) | ![Tourist home](docs/screenshots/tourist-home.png) | ![Find a place](docs/screenshots/find-place.png) |

| Recommended places | Admin dashboard | Add a place |
|---|---|---|
| ![Recommended places](docs/screenshots/recommended.png) | ![Admin dashboard](docs/screenshots/admin-dashboard.png) | ![Add a place](docs/screenshots/add-place.png) |

## Features

**Tourist**
- Sign in and view profile
- Find places by city and category
- View a place's image and bookmark it

**Admin**
- Sign in
- Add a place with its city, category, price range and image
- Remove a place along with its bookmarks
- Create new admin accounts

## Documentation

The team also wrote a project management plan (SPMP), requirements specification (SRS), design specification (SDS) and test plan (STS). They are not included in this repository yet.

## Data model

```mermaid
erDiagram
    ADMIN ||--o{ PLACE : manages
    TOURIST ||--o{ BOOKMARK : saves
    PLACE ||--o{ BOOKMARK : "is saved in"
```

## Tech stack

Java (Swing), MySQL, JDBC, NetBeans

## Running it locally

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

## Known limitations

This is a course prototype, and some of the documented design is not implemented:

- Bookmarks are saved, but the page for viewing them is not built.
- Search uses city and category. Budget and date are shown but not applied.
- The tourist sign-up screen exists but is not linked from the sign-in screen.
- The results table shows the city and category columns swapped.
- Passwords are stored as plain text, and the account creation queries are not parameterized.

## Team

Built by a team of five students. My role was **Software Testing Lead** (Layan Almohawish).
