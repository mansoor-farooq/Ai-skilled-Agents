---
name: sr-debugging
description: Use for bugs with unclear cause, flaky failures, regressions, production incidents. Reproduce, isolate, prove root cause, fix, add a regression test.
---

# Debugging protocol
1. **Reproduce** with a minimal, repeatable command or test. If you cannot reproduce, say so and collect logs/inputs instead of guessing.
2. **Hypotheses**: list 3 plausible causes ranked by likelihood. Plan one cheap check per hypothesis (log line, assertion, bisect, diff of recent changes).
3. **Isolate**: binary-search the code path or commit range (`git bisect` when history is available). Change one thing at a time.
4. **Prove root cause** with evidence (the exact value or line that is wrong) before fixing. A fix that "seems to work" without a proven cause is not done.
5. **Fix the cause**, not the symptom. Check sibling code with the same pattern.
6. **Regression test** that fails before and passes after; run the surrounding suite.
7. Report: symptom, root cause, fix, test evidence, similar spots checked.
Token tip: grep for the error text first; read only the failing function and its callers.
