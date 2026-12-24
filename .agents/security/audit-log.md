# Audit Log

Append-only record of what agents did and what the transport returned. Facts only.

## What to log
- Task state changes: created, claimed, review, done, blocked (who, when).
- Execution requests: command id, mode, transport, task id.
- Execution results: status, exit code, a short output summary.
- Ownership changes and lock acquire/release.
- Handoffs and blockers.
- Approval requests and the human decision.

## Where
- Default path: $AUDIT_LOG_PATH (append-only NDJSON).
- One record per line: time, agent, role, task, action, result.

## Record shape

```yaml
time: "YYYY-MM-DDTHH:MM:SSZ"
agent: "id"
role: "role"
task: "T-0001"
action: "exec | claim | review | approve | lock | handoff | error"
mode: "auto | ask | deny"
result: "ok | fail | refused | timeout"
note: "short, no secrets"
```

## Never log
- Secrets, tokens, session keys, passwords, private keys, .env content.
- Full command output if it may contain secrets; log a summary instead.
- Personal data beyond what the task needs.


## Rules
- Append-only. Never edit or delete a record; correct with a new record.
- Any role may append; no role may rewrite history.
- Read access is fine; the log never holds secrets.
- Keep the log outside the committed source unless the project chooses to commit it.
- The Reviewer reads the audit log before approving a task.
- Rotate by date if it grows; keep old files, never truncate.
- Record refused commands too; a refusal is evidence, not an error to hide.
