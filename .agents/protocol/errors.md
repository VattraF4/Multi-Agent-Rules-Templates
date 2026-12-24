# Errors

Name the error class before fixing. Do not loop on the same failure.

## Classes
- syntax: command or code does not parse.
- permission: bridge or role refused the action.
- not_found: path, file, or task missing.
- conflict: file lock or concurrent write.
- test_fail: verification did not pass.
- timeout: command or bridge did not respond.
- rate_limit: 429 or quota hit.
- unknown: none of the above; include raw output.
## Retry
- Retry once after fixing the cause. Do not retry an unchanged command.
- rate_limit: stop parallel calls, wait, retry once with a smaller scope.
- permission: do not retry; raise an approval request with the target named.
- conflict: wait for the owner to release, then retry once.
- timeout: check whether the command ran before retrying.

## Escalate
- After 3 failures of the same class, stop and report.
- Report: command id, error class, raw error, facts verified, next step.
- Blocked tasks record the blocker in the ledger and notify the Orchestrator.
- Only a human can approve destructive or shared-environment actions.
