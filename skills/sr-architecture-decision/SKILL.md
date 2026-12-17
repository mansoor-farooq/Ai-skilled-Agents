---
name: sr-architecture-decision
description: Use for architecture, data model, product-model or technology decisions. Produces two genuinely different options, a comparison, a recommendation and an ADR.
---

# Architecture decision
1. **Context**: requirements, scale (users, tenants, data volume), constraints (team, budget, deadline, existing stack), and what must never break.
2. **Option A and Option B**: different core approaches (for example single-tenant installs vs multi-tenant SaaS; relational vs document; sync vs event-driven; build vs adopt open source). Sketch data model and main flows for each.
3. **Compare** in a table: fit, complexity/time, scalability, data integrity, UI/UX, security/tenant isolation, operations cost, migration path, risk.
4. **Recommend** one (or a hybrid) and say what would change the decision.
5. **ADR** (short): decision, alternatives rejected and why, consequences, follow-ups. Save it where the project keeps docs.
6. Check the decision against future needs: new module, bigger data, second region, mobile, offline, audit/compliance.
Ask the owner only when the choice depends on business facts you cannot know.
