---
name: hod-workflow-engine
description: Use for workflows, state machines, approval flows, background jobs, queues, schedulers, retries, event-driven or multi-step processes.
---
# Workflow and jobs

1. Draw the states and allowed transitions as a table (from, event, to, guard, side effect). Anything not in the table is rejected.
2. Store state in the database, with a version or timestamp, so a restart resumes correctly.
3. Every step is idempotent: running it twice has the same result. Use an idempotency key for external effects (payments, emails).
4. Retries: bounded count, exponential backoff, then a dead-letter or failed state a human can see and replay.
5. Timeouts on every wait; no job runs forever. Long work is split into resumable steps.
6. Concurrency: lock or compare-and-set on the state change so two workers cannot take the same job.
7. Log each transition with a correlation id so a flow can be traced end to end.
8. Verify: happy path, a forced failure with retry, a duplicate delivery, a crash mid-step. Else NOT VERIFIED.
