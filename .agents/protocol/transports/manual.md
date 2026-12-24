# Transport: Manual

The human runs the command and pastes the output. Always available; no bridge or app required.

## Request shape
- Agent states the command, mode, and a short reason.
- Human runs it and pastes the actual output.
- Agent records the result and continues.

## Mode mapping
- ask is the default and the only mode for writes.
- auto only when the human has pre-approved that exact read-only command.
- deny actions are never sent; the agent says why it cannot run them.
## Id and result
- Agent keeps its own sequential command ids in the task ledger.
- Human output is copied exactly; truncate only if huge and say so.
- Tag a claim [checked] only when the pasted output proves it.
- If the human does not run it, the command is not executed; do not assume it was.

## Rules
- Never ask the human to run a denied or secret-reading command.
- One command at a time; show the exact command so it can be copied.
- Record command, id, mode, and result in the audit log.
- This adapter satisfies transports/generic.md.
