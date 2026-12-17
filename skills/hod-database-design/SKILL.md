---
name: hod-database-design
description: Use when designing or changing database schemas, tables, indexes, relations, queries or migrations (SQL, Postgres, MySQL, SQL Server, Prisma, EF).
---
# Database design

1. Read the current schema and migrations first. Never guess table or column names.
2. Model the real entities and their lifecycle. Name the primary key, every foreign key, and the delete behavior (restrict, cascade, soft delete) explicitly.
3. Money = exact decimal, never float. Time = UTC timestamp. Status = constrained enum or lookup, not free text.
4. Add constraints in the database (NOT NULL, UNIQUE, CHECK, FK), not only in code.
5. Index for the queries you actually run: foreign keys, filters, sort columns. Explain the slow query before adding an index.
6. Migrations: small, reversible, safe on live data. Adding a NOT NULL column = add nullable, backfill, then enforce. Back up before destructive steps.
7. Multi-tenant data: tenant id on every row and in every unique index and query.
8. Verify: run the migration on a copy, run the key queries, show the plan or row counts. Else NOT VERIFIED.
