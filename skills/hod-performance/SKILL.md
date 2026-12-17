---
name: hod-performance
description: Use when something is slow or heavy: slow pages, queries, APIs, memory or CPU use, large lists, load or scale concerns.
---
# Performance

1. Measure first. Get a number (time, queries, memory) and a repeatable way to produce it. No number, no optimization.
2. Find the bottleneck with a profile, query plan or trace, not by guessing.
3. Fix the biggest cost only: usually N+1 queries, missing index, no pagination, repeated work, or large payloads. Then re-measure.
4. Prefer the simple fix (index, batch, cache with expiry, limit fields) over a rewrite.
5. Caches need an owner and an invalidation rule; say what makes stale data impossible or acceptable.
6. UI: render less (virtualize long lists, lazy load), avoid blocking the main thread, ship less JS.
7. Load: state the target (users, requests per second) and test to it; watch the database first.
8. Report before and after numbers. Without both, say NOT VERIFIED.
