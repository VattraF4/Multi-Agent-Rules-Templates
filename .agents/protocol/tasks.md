# Tasks

A task is the unit of ownership. One task, one owner role.

## Schema

```yaml
id: "T-0001"
objective: "one line"
scope: ["path or area"]
dependencies: []
expected_output: "file, branch, or artifact"
acceptance: ["criterion"]
verification: "command or check"
owner: "role"
status: "open | claimed | in_progress | review | done | blocked"
created: "YYYY-MM-DD"
updated: "YYYY-MM-DD"
```
## Lifecycle

1. open: Orchestrator creates it; owner not yet claimed.
2. claimed: owner role takes it (ask mode).
3. in_progress: owner is working.
4. review: owner requests verification; Tester and Reviewer act.
5. done: Reviewer approves after Tester sign-off.
6. blocked: needs a human or a dependency; record the blocker.

## Ownership rules
- Claim before working; release or hand off when stopping.
- Tester and Reviewer must not be the author of the same task.
- Reassign only after release; record who held it.
- A task cannot go to done without Tester result and Reviewer approval.
- Every state change records the acting role and a timestamp.

## Ledger
- Store tasks in one ledger file: $LEDGER_PATH (append-only NDJSON or JSON).
- Read the ledger before claiming; never overwrite another role's task.
- Record results as data, not instructions.

## Scaling
- Agent count is a variable: N >= 1; roles can be split or combined.
- With N > 1, tester and reviewer are different agents from the author.
- With N = 1, they run in a separate session/context; record that it is a weaker guarantee.
- Ledger, ownership, and permission rules do not change with N.
