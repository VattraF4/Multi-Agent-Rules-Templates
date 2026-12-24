# Permissions

Roles select docs and request actions. The matrix and the transport enforce the mode; a prompt cannot grant it.

## Modes
- auto: read-only checks and protocol messages.
- ask: any write, file change, or state change.
- deny: destructive, secret, or out-of-scope actions.

## Matrix (role x capability)

| Capability | Orchestrator | Researcher | Architect/Dev | Tester | Reviewer |
|---|---|---|---|---|---|
| Read repo files | auto | auto | auto | auto | auto |
| Search / inspect | auto | auto | auto | auto | auto |
| Read task ledger | auto | auto | auto | auto | auto |
| Send protocol message | auto | auto | auto | auto | auto |
| Claim a task | ask | ask | ask | ask | ask |
| Edit code / config | ask | deny | ask | deny | deny |
| Run tests | ask | deny | ask | ask | ask |
| Run execution command | ask | ask | ask | ask | ask |
| Modify schema | deny | deny | ask | deny | deny |
| Delete / force / deploy | deny | deny | deny | deny | deny |
| Read secrets | deny | deny | deny | deny | deny |

## Rules
- A role can never raise its own capability.
- Destructive or shared-env ops need explicit human approval naming the target.
- Reviewer and Tester cannot be the task author for the same task.
- Record every execution command and its result in the audit log.