# Transport Adapter: Generic

Every transport adapter must describe how to carry an execution request and get a result. The transport is pluggable; the protocol is not.

## Must define
- Request shape: command, mode, id, timeout.
- Mode mapping: how auto | ask | deny is expressed or enforced.
- Id sequence: how ids increment and where they are tracked.
- Result shape: status, exit code, output.
- Enforcement: whether the transport or the bridge refuses disallowed actions.
- Approval: how a human approves ask or destructive actions.
- Audit: where command id, mode, and result are recorded.
## Rules
- The transport never grants permission; it carries or refuses a request.
- If a transport cannot enforce mode, it must default to ask.
- Never invent a result. Wait for the transport's actual output.
- Never put a session key, token, or secret into a file, log, or message.
- One command per request; single-line, ASCII where the transport requires it.
- Report a missing or undetected transport; do not fake a result.

## Choosing a transport
- Name the transport in the task or project config: $TRANSPORT.
- One project uses one default transport unless a task states otherwise.
- An adapter can be added without changing the core protocol.
- Load only the adapter for the transport in use.
