# Contracts

Load for writes to shared state, jobs, events, retried handlers. Skip for read-only or UI work.

## Protected writes
Applies to money, stock, status, quantity, uniqueness, ownership, reservations.
1. Open one transaction.
2. Lock every row that decides the outcome ($LOCK_SYNTAX) before reading it. Lock parents before children.
3. Re-check status, availability, quantity, authorization after locking.
4. Write state change and audit rows in the same transaction.
5. Return after commit. Never hold a lock during HTTP, mail, PDF, or uploads.

An unlocked read-modify-write on state that concurrent callers can change is a bug.

## Idempotency
- Persist a marker ($MARKER_COLUMN) or unique key in the same transaction as the effect.
- Check the marker on entry; return early if the transition already happened.
- Enforce identity with a DB unique constraint, not in-memory.

## Post-commit work
Use $AFTER_COMMIT_MECHANISM for slow or external effects.

## Schema truth
Columns, nullability, defaults, enums, FKs come from $SCHEMA_SOURCE. Model fields and comments do not prove a column exists.

## Boundaries
- Handlers parse/validate, then call a service. Services never receive request objects.
- Domain exceptions are converted to responses at one boundary.

## Project invariants
- $PROJECT_INVARIANT_1
- $PROJECT_INVARIANT_2