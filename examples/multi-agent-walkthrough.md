# Multi-Agent Walkthrough

EXAMPLE ONLY - not a live test result. Shows how one task moves through the roles using the protocol files. Transport shown: manual (any transport works).

## Task T-0001

```yaml
id: "T-0001"
objective: "Add input validation to the signup handler"
scope: ["src/signup.js", "tests/signup.test.js"]
dependencies: []
expected_output: "patch + passing focused test"
acceptance: ["invalid email is rejected", "valid signup still works"]
verification: "npm test -- signup"
owner: "architect-developer"
status: "open"
```

## 1. Orchestrator: plan and assign
- Creates T-0001 in the ledger, owner architect-developer.
- Splits a read-only question first: "where is signup validated today?" -> researcher.
- Sends message M-0001 (type=request, correlation C-0001).

## 2. Researcher: evidence
- Reads .agents/map.md for the handler path; reads the signup handler.
- Runs one read-only check (mode=auto) via the transport.
- Replies M-0002 (type=response, correlation C-0001):
  - [checked] signup handler at src/signup.js, no validation on email.
  - [guess] validation belongs in a small helper before the DB write.
- No code changes. Task remains owned by architect-developer.

## 3. Architect/Developer: implement
- Claims T-0001 in the ledger (status claimed -> in_progress).
- Checks ownership.md: src/signup.js and tests/signup.test.js are free; claims them.
- Adds validation + one regression test.
- Runs the focused test (mode=ask) through the transport; records result.
- Sets status=review; sends handoff to tester and reviewer (different agents).

## 4. Tester: verify
- Not the author. Reads task, testing.md, the diff.
- Runs the focused test; records command, exit code, which acceptance it proves.
- Both criteria pass. Writes result to the audit log; notifies orchestrator.
- Does not fix code; if it failed, it would hand back to architect-developer.

## 5. Reviewer: independent check
- Not the author, not the tester. Reads diff, tester result, audit log.
- Checks scope, acceptance evidence, no secrets/forbidden paths, regression test.
- Approves: sets status=done; records approval in the audit log.
- If rejected: states the failing criterion and returns the task to architect-developer.

## Done state
- Orchestrator sees tester + reviewer sign-off and closes T-0001.
- Ledger and audit log hold the full trail: claim, edits, test, review, approval.

## What a real live test needs
- N agent sessions (any provider; N >= 1, roles split or combined) + one transport (e.g. browserbridge, opencode, manual).
- Shared workspace and task ledger paths set in the project config.
- This walkthrough is documentation, not a verified run.
