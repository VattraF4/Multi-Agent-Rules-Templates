# Testing

- Focused run: $FOCUSED_TEST_CMD. Full suite only for shared infrastructure, migrations, auth, config, or when asked.
- Use a disposable test database ($TEST_DB). Never test against shared or production data.
- Fixtures include every required NOT NULL value.
- Assert persisted state and returned behavior, not messages or markup.
- Cover happy path, invalid input, and the repeated or concurrent transition.
- For retried mutations, assert exactly one record or effect.
- Test authorization separately from business logic. Mock only at the network boundary.
- A bug fix needs one regression test that fails without the fix.
- Syntax, lint, or build success alone does not prove behavior.
- Failure handling: reproduce once, name the error class, fix the cause, rerun. After 3 failures of one class, stop and report.
- Test commands can be slow ($TEST_COST_NOTE). Batch edits, then run once.
- The tester of a task must be a different agent from its author. Record the result for the reviewer.