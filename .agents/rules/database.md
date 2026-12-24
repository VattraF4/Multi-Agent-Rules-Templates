# Database Rules

- Schema truth is $SCHEMA_SOURCE. Never trust model fields or docs over it.
- Committed migrations are immutable. Change schema with a new additive migration.
- Migrations run in CI on a disposable DB before merge.
- Name constraints and indexes explicitly; no unnamed FKs.
- Every FK column gets an index unless justified.
- NOT NULL on new columns unless a default or backfill is defined.
- Backfills are batched and resumable; never lock a large table in one statement.
- Destructive schema changes (drop, truncate, column removal, type narrowing) need explicit approval naming the target.
- Never run migrations against production without human approval and a stated rollback plan.
- Verify a column, enum, or default in $SCHEMA_SOURCE before writing code that uses it.
- Keep migrations and their rollback together. Note any portability limit for raw SQL.