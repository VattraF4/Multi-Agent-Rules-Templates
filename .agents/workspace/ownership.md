# Workspace and Ownership

Multiple agents share one workspace. Every shared file has one owner at a time.

## Shared workspace
- Workspace root: $WORKSPACE_DIR (never a path outside it unless the task names it).
- Source of truth is the repository; the workspace holds checkouts, temp files, and job output.
- Agent scratch lives under $SCRATCH_DIR; never commit it.

## Ownership
- Each task lists the files it will touch, in the ledger.
- One owner per file at a time; ownership ends when the task is done or released.
- A file not listed in any task is unowned; claim it first.
## Locks
- Lock before editing a shared file: $LOCK_MECHANISM.
- A lock names the task id and owner; release it when the edit lands.
- Never edit a file locked by another task. Wait or ask the owner to release.
- A stale lock (owner ended or task closed) is released after confirming with the Orchestrator.

## Conflicts
- Concurrent edits to one file are a conflict; do not force-merge.
- On conflict: stop, record the file and both tasks, notify the Orchestrator.
- The Orchestrator serializes the edits or reassigns ownership.
- Never overwrite changes you did not make.

## Ownership matrix (role x area)

| Area | Default owner |
|---|---|
| Source code | Architect/Developer |
| Tests | Tester (writes), Architect/Developer (fixes) |
| Schema/migrations | Architect/Developer (with approval) |
| Docs | Role that owns the task |
| Task ledger | Orchestrator |
| Audit log | Append-only; any role appends |

## Rules
- Ownership is claimed in the task ledger, not implied.
- A file may be read by any role; only the owner writes it.
- Handing off a file: record the new owner in the ledger before editing.
- Never commit scratch, temp files, or secrets.
- Record ownership changes in the audit log with the task id.
