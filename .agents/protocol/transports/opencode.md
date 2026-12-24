# Transport: OpenCode (skeleton)

Skeleton adapter. Fill the placeholders from the OpenCode version in use; do not guess.

## Request shape
- How a command is sent to OpenCode: $OPENCODE_SEND_SHAPE
- How a mode is expressed: $OPENCODE_MODE_MAP
- How ids increment and where they are tracked: $OPENCODE_ID_SEQ
- Result shape (status, exit, output): $OPENCODE_RESULT_SHAPE
## Enforcement and approval
- Whether OpenCode enforces mode or the host does: $OPENCODE_ENFORCEMENT
- If it cannot enforce mode, default to ask.
- How a human approves ask actions: $OPENCODE_APPROVAL
- Where command id, mode, result are logged: $OPENCODE_AUDIT

## Rules
- Fill every placeholder from verified OpenCode behavior; ask the user if unknown.
- Delete lines that do not apply. No placeholder may remain after installation.
- This adapter must satisfy transports/generic.md.
- If OpenCode has no enforcement, state that plainly and require human approval for writes.
