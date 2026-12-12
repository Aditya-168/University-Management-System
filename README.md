# University Management System

A Java Swing desktop application for university administration, backed by MySQL through JDBC. The original application was a joint student project credited in `About.java` to EdisIon and Aditya; this branch adds a reconstructed database setup, parameterized database queries, documentation, and SQL practice demonstrations. The database schema was derived from the existing Java queries, rather than recovered from the original database.

## Features

- Student and faculty registration, search and updates.
- Student and faculty leave records.
- Examination subject and marks entry, with transactional inserts and latest-semester results.
- Fee structure and fee-record management (not an online payment gateway).
- Local demonstration login.

## Technologies

Java, Swing/AWT, JDBC, MySQL 8.0+, JCalendar and ResultSet2xml. The original JAR dependencies are in `Project/`.

## Database implementation

| File | Purpose |
| --- | --- |
| [database/schema.sql](database/schema.sql) | Nine tables, keys, foreign keys, constraints and two reporting views |
| [database/demo_data.sql](database/demo_data.sql) | Fictional records for demonstration |
| [database/queries.sql](database/queries.sql) | Filters, joins, aggregation, subqueries, window functions, views and transaction-based CRUD |
| [database/checks.sql](database/checks.sql) | SQL checks with expected boolean results |

```mermaid
erDiagram
  STUDENT ||--o{ STUDENTLEAVE : records
  TEACHER ||--o{ TEACHERLEAVE : records
  STUDENT ||--o{ SUBJECT : takes
  SUBJECT ||--o| MARKS : has
  STUDENT ||--o{ FEECOLLEGE : pays
  FEE ||--o{ FEECOLLEGE : prices
```

The login table is independent. Subject and marks use the composite key (rollno, semester). Fee records use the composite key (rollno, semester). The schema retains some legacy text-based dates and a five-subject structure to remain compatible with the original GUI.

## Setup (local demonstration)

1. Install JDK 17 and MySQL 8.0.16 or newer. Open a MySQL client and execute `database/schema.sql`, then `database/demo_data.sql` on a fresh database. Do not run these scripts against production data.
2. Create a local database account with only SELECT, INSERT, UPDATE and DELETE privileges on university.*. Set its password privately.
3. In the MySQL client, create a demonstration login using `INSERT INTO university.login VALUES ('demo', SHA2('YOUR_LOCAL_DEMO_PASSWORD',256));` after replacing the placeholder with a private demo password.
4. Set environment variables `UMS_DB_USER`, `UMS_DB_PASSWORD`, and optionally `UMS_DB_URL` (defaults to `jdbc:mysql://localhost:3306/university`). Do not commit credentials.
5. In IntelliJ IDEA, open `Project/university management system`. Mark `src` as a sources root and add the three JAR files in `Project/` as module dependencies. The `src/icon` folder must remain on the runtime classpath. Run `university.management.system.Splash`.
6. Execute `database/queries.sql` to explore SQL examples and `database/checks.sql` to check the expected demo results. Each check should return 1.

## Security and limitations

This is an educational local application, not production-ready software. Credentials are read from the environment. Dynamic SQL is parameterized; the paired examination writes use a transaction. The demo login stores a SHA-256 digest, which is not a production password-storage scheme; a deployed system should use a salted adaptive hash and proper authorization. The original GUI uses direct JDBC connections and legacy resource management, including some unclosed connections and result sets. The calculator and notepad menu actions are Windows-specific. No live payment processing or web deployment is claimed.

The reconstructed schema and updated application require local compilation and MySQL integration testing. The included checks specify expected results, not evidence that a live database run has occurred. Original historical commits may contain obsolete database credentials; rotate them if they were ever used.

## Credits

Original student application: Edision and Aditya (as credited in the original About screen). Database reconstruction and repository improvements were prepared with AI assistance. Individual contributions should be described accurately.
