---
name: sr-planner-handoff
description: Use when the project has a plan or task list written by a planner (human or AI) (handoff file, plan.md, docs/*HANDOFF*.md) and you are the executing agent. Defines how to execute exactly, stay in scope, and report with evidence so the planner can review it.
---

# Executing a plan written by a planner (planner -> executor)

Roles: the planner plans, decides architecture and approves. You implement and verify. You do not redesign.

## Before starting
1. Read the project's AGENTS.md / CLAUDE.md or equivalent project rules and the handoff file named by the task (first ~60 lines for status, then only your task section). Project rules override the global rules.
2. Restate your task in 2 lines: ID, files likely touched, acceptance criteria. If acceptance criteria are missing, derive them and mark them `ASSUMED`.
3. If the plan conflicts with the code, or is ambiguous on a decision that changes design, STOP and ask with a concrete question and your recommendation. Otherwise proceed.

## While working
- Smallest change that meets the criteria. No unrelated refactors, no extra features, no dependency upgrades unless the task says so.
- Follow the project's forbidden actions (for example: no git push, no destructive DB commands, no production credentials).
- Verify with real commands (tests, typecheck, build, browser run when UI).

## Report back (append to the handoff file under your task ID)
```
### <TASK-ID> status: DONE | PARTIAL | BLOCKED
Changed: files + one line each
Verified: exact commands + real results (pass/fail counts)
Deviations from plan: none | list with reason
Not verified / risks: list (say NOT VERIFIED where true)
Next suggested step: one line
```
Never mark DONE without passing evidence. If tests fail, status is PARTIAL or BLOCKED and the output is quoted. Keep the report short so the planner spends few tokens reviewing it.
