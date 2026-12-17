---
name: hod-erp-flows
description: Use for ERP and business-system work: accounting, ledger, invoices, inventory, purchasing, sales orders, HR/payroll, approvals, audit trail, reports.
---
# ERP and business flows

1. Map the document flow first (e.g. quote -> order -> delivery -> invoice -> payment) with the status of each document and who may move it.
2. Money and stock are ledgers: record entries, never overwrite balances. Corrections are reversing entries, not edits.
3. Every posting is atomic: debits equal credits, stock in equals stock out, in one transaction.
4. Posted or approved documents are immutable; changes go through cancel/amend with a reason.
5. Audit trail on every state change: who, when, old value, new value.
6. Numbering is gap-free per series and concurrency-safe. Dates, currency, tax and rounding rules are explicit and tested.
7. Approvals: role, limit and escalation defined in data, not hard-coded.
8. Reports must reconcile to the ledger. Show one reconciliation as proof.
9. Verify with a worked example (real numbers end to end). Else NOT VERIFIED.
