---
name: sr-safe-change
description: Use for refactors, database migrations, dependency upgrades and other risky changes in a working codebase (ERP, multi-tenant, financial data).
---

# Safe change protocol
- **Refactor**: lock current behavior with tests first, change structure in small steps, run tests after each step, no behavior change mixed with restructuring.
- **DB migration** (Prisma/SQL): read the schema and affected queries; additive first (add column nullable, backfill, then enforce); never drop/rename in one step with live data; write rollback notes; run on a copy/test DB; check indexes and locks on big tables; never run reset or force commands on a real database.
- **Dependency upgrade**: read the changelog/migration guide, upgrade one major at a time, fix deprecations, run build + tests + a manual smoke of critical flows.
- **Data-bearing changes** (stock, invoices, ledgers, payments): preserve audit trail, use transactions, keep money in integer minor units or decimal types, test rounding and concurrency.
- Always state blast radius (what could break), the check that would reveal it, and how to roll back.
