# Code Rules

- Follow existing repo conventions. Where silent, use the stack idiom.
- No new dependency for what stdlib or an existing package does.
- Small functions, one responsibility. Reuse existing helpers first.
- Keep domain logic out of transport handlers. New code goes in the closest existing domain folder.
- Preserve public APIs unless a breaking change is approved.
- No speculative abstractions, flags, or compatibility shims.
- Validate every external boundary. Bind query params; never interpolate input into SQL.
- Prefer ORM/query-builder APIs. Raw SQL only when needed; note portability limits.
- Show generic errors to users. Log context, never tokens or secrets.
- External calls need a timeout and a retry policy.
- Change only what the task needs. Preserve unrelated formatting. Remove temp files and debug logging.
- Comment only where clarification is needed.
- One agent owns a file at a time; check .agents/workspace/ownership.md before editing shared files.