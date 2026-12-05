# SQL Internship Practice

A learning portfolio with synthetic employee and department data. Starter exercises, not actual AMPIEST ENGINEERS work or company data.

## How to run (MySQL Workbench)
1. Connect to your local MySQL instance.
2. Run `CREATE DATABASE sql_practice;` then `USE sql_practice;`.
3. Open and execute `01_schema.sql`, `02_sample_data.sql`, then `03_queries.sql`.
4. Run `04_crud.sql` last. It uses a transaction and rolls back its example changes.
5. Try `05_exercises.md` yourself and save your solutions in `solutions.sql`.

The scripts also use portable SQL suitable for PostgreSQL (create and connect to a database first). Re-run the schema only in this dedicated practice database: it drops its sample tables.

## Topics
CRUD, INNER JOIN, LEFT JOIN, GROUP BY, HAVING, subqueries, aggregate functions, views and indexes.

## Database connectivity
See `jdbc-example/` for a separate Java 17 + Maven + MySQL JDBC demo. It reads credentials from environment variables.

## Learning checklist
- [ ] Run every query and explain its output.
- [ ] Write solutions to the exercises.
- [ ] Test JDBC connectivity and document what you learned.
- [ ] Add your own synthetic dataset and screenshots (without credentials).
