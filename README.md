# Emergency Room Database

**Ensar Fejzic** and **Alen Dizdaric** collaborated on this CS 388 Database Systems academic project at Mount Mercy University in December 2025. **Ensar Fejzic independently authored the SQL implementation.** The database models emergency-room visits, staff, room assignments, diagnoses, procedures, medications, reports, insurance, and billing.

**All patient data is synthetic.** The seed provides 96 academic sample rows across 12 tables. The audit table starts empty. Public seed values use example email addresses, fictional phone numbers, and placeholder street, city, ZIP, and insurance policy values.

## Run locally

Use a MySQL or MariaDB command-line client and an account with privileges to create the demo schema, tables, procedure, and trigger and to load the seed. MySQL installations can use `mysql` in place of `mariadb`. The `-p` option prompts for a password. Use a dedicated empty schema and a regular client batch import that stops on errors.

```sh
mariadb -u YOUR_DB_USER -p -e "CREATE DATABASE emergency_room_demo CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"
mariadb -u YOUR_DB_USER -p emergency_room_demo < sql/schema.sql
mariadb -u YOUR_DB_USER -p emergency_room_demo < sql/seed.sql
mariadb -u YOUR_DB_USER -p --table emergency_room_demo < sql/queries.sql
```

Run these commands from the repository root in a shell that supports `<` input redirection, such as Bash or Windows Command Prompt. In PowerShell, connect with `mysql -u YOUR_DB_USER -p emergency_room_demo` after creating the schema, then run `SOURCE sql/schema.sql`, `SOURCE sql/seed.sql`, and `SOURCE sql/queries.sql` in the client.

The schema import creates the stored objects under the importing account. That account supplies the execution privileges for the procedure and trigger and should remain available. Call `CALL GetPatientVisits(10003);` in the client to see a sample visit history.

## SQL demonstrated

| Topic | Project example |
| --- | --- |
| Joins | Connect patients to visits and room assignments, or compare home medications with emergency-room treatments. |
| Aggregation | Count visits by staff ID using `COUNT`, `GROUP BY`, and `HAVING`. |
| Subqueries and set operations | Find home medications absent from the treatment list with a `NOT IN` subquery, and combine the two medication lists with `UNION`. |
| Indexing | Index `patient.Last` for last-name searches and index the foreign-key columns used to join related tables. |
| Constraints | Define 12 primary keys, 16 foreign keys, and column nullability. The recovered audit table has no primary key, so it can store multiple snapshots for the same patient. |
| Stored procedure | `GetPatientVisits` accepts a patient ID and returns that patient's visits with the latest arrival first. |
| Trigger | `before_patient_update` records the previous patient row, the action, and the timestamp in `trigger_patient`. |
| Access control | The original permission example grants and revokes `SELECT` on the patient table for a local account. See the [permission example](docs/permissions.md). |

The [recovered queries](sql/queries.sql) preserve the original query behavior. Comments identify where the original SQL and report prompts diverge. The [SQL examples](docs/sql-examples.md) document the data-changing and DDL exercises.

## Conceptual design and recovered schema

The original ER diagram describes the conceptual design. The executable schema comes from a MySQL Workbench Data Export of the MariaDB 10.4.32 database. The original diagram and course documents are retained privately.

- The diagram includes a **Patient Allergy** entity. The export has no allergy table and includes `trigger_patient`, an audit table absent from the diagram.
- The diagram gives some relationships stricter cardinalities than the export enforces. In the recovered schema, all foreign-key columns are nullable. For example, `bill.VisitID` can be `NULL` and is not unique, so the database allows multiple bills for a visit.
- The final report demonstrates a `CHECK` constraint and creating and dropping a `VisitSummary` view. The export has no `CHECK` constraint or persistent view. The repository records those as report exercises.
- The standalone SQL demonstrates `GRANT` and `REVOKE`. The export contains no account definitions or grants. The permission example is applied manually when needed.

## Runtime verification

The checks below passed on two fresh, isolated Windows instances running **MariaDB 10.4.32** and **MySQL 8.0.43**. Foreign-key checks were enabled during import.

| Check | Result on both engines |
| --- | --- |
| Clean import and schema metadata | All 13 tables and their column definitions, 16 foreign keys, 12 primary keys, and 18 secondary indexes matched the export. |
| Seed data and constraint enforcement | All 96 rows loaded with the expected per-table counts. Inserts with an invalid foreign key, a duplicate primary key, or a `NULL` in a required column were rejected. |
| Queries and procedure | All 12 read-only examples ran. `GetPatientVisits` returned the expected rows in arrival order for every seed patient and returned an empty result for an unknown ID. |
| Audit trigger | A patient update recorded the complete previous row, action, and timestamp. Rolling back the transaction also rolled back the audit row. |
| Access control | A demo reader could select from `patient` after the grant, was denied access to `staff`, and lost `patient` access after the revoke. |

Runtime verification was limited to these Windows installations. A case-sensitive host and other server versions were outside the test environment. The legacy data-changing and DDL exercises are reference material and were outside the import test.

## Repository contents

| Path | Purpose |
| --- | --- |
| [`sql/schema.sql`](sql/schema.sql) | Tables, constraints, indexes, procedure, and trigger from the recovered export. |
| [`sql/seed.sql`](sql/seed.sql) | Synthetic seed data loaded in dependency order. |
| [`sql/queries.sql`](sql/queries.sql) | Twelve read-only SQL examples from the original project. |
| [`docs/permissions.md`](docs/permissions.md) | Recovered table-level access control example. |
| [`docs/sql-examples.md`](docs/sql-examples.md) | Reference for the original data-changing and schema exercises. |
