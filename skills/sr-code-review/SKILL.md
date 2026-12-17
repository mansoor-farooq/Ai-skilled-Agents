---
name: sr-code-review
description: Use to review a diff, PR or just-written code for correctness, security, performance, tests and maintainability before reporting it done.
---

# Review protocol (read the diff, not the whole repo)
Check in this order and report only real findings with file:line and a suggested fix:
1. **Correctness**: logic errors, off-by-one, null/empty, wrong conditions, unhandled errors, race conditions, money/rounding/time-zone bugs.
2. **Security**: input validation, authN/authZ on every route, tenant scoping on every query, injection, secrets, unsafe deserialization.
3. **Data safety**: migrations reversible, no destructive queries without WHERE, transactions around multi-step writes, idempotency.
4. **Performance**: N+1 queries, missing indexes/pagination, unbounded loops or memory, blocking calls on hot paths.
5. **Tests**: new logic covered, edge cases, regression test for bugs, no skipped or weakened tests.
6. **Modern code**: no deprecated APIs, current idioms, no dead code or duplication.
Rank findings: BLOCKER / SHOULD FIX / NIT. If nothing is wrong, say "no findings" and list what you checked. Never invent issues to look thorough.
