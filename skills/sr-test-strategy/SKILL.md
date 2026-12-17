---
name: sr-test-strategy
description: Use when deciding what tests to write or when quality gates are needed for a feature: unit, integration, E2E, load, security, accessibility.
---

# Test strategy
- **Pyramid**: many fast unit tests for logic, fewer integration tests (real DB/API boundary), few E2E tests for critical user journeys.
- Per feature: happy path, validation errors, permission denied, empty/huge input, concurrent action, partial failure, and tenant-isolation check for multi-tenant data.
- Bugs: write the failing test first.
- Use real dependencies at integration level (test database) instead of mocking the thing under test. Mock only external services.
- **Load/perf**: pick the hot endpoints, define target (requests/s, p95 latency, error rate), run a load test (k6/autocannon/Postman CLI), watch DB query count and memory. Report numbers, not feelings.
- **UI**: drive the real browser (Playwright) for critical flows, check console errors, mobile width, RTL and non-Latin text if the product supports it.
- **Flaky tests** are bugs: find the race or shared state, do not add retries to hide it.
- Run the narrowest relevant test first, the full suite once before reporting.
- Report: what was added, command, pass/fail counts, what is still untested.
