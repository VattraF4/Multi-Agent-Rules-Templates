# Handoff

Write this block when work spans sessions, context is nearly full, or a blocker needs a human. Nothing else.

```yaml
task: "$TASK"
agent: "$AGENT_ID"
status: "ready | blocked | review"
goal: "$OUTCOME"
files: ["$EXACT_PATH"]
verified: "$CHECKS_RUN_AND_RESULT"
traps: ["$NON_OBVIOUS_FACT"]
next: "$EXACT_PATH_AND_ACTION"
blocker: null
```

- Exact paths only. Under 150 words. No source dumps or secrets.
- Record only facts that would cost more than two tool calls to rediscover.
- Set blocker only when human input is required.
- For inter-agent handoff, also name the receiving role in `next`.
- The next session reads this block and the listed files, then continues. Do not re-audit.