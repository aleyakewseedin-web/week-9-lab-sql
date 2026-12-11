# Week 9 Lab Starter: PostgreSQL for the Task Board

SFWE475 Advanced Web Programming. Chapter 8: PostgreSQL Modeling and SQL.

Follow the lab sheet. In short:

```bash
docker compose up -d
docker compose exec db psql -U postgres -d taskboard
```

Files you will edit: `db/migrations/002_...sql`, `003_...sql`, `db/seed.sql`, `db/queries.sql`.
You will also create `db/migrations/004_add_due_date.sql`.

Start again from zero at any time (this deletes all data in the database):

```bash
docker compose down -v
docker compose up -d
```
