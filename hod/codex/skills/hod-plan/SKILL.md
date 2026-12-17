---
name: hod-plan
description: HOD Planning Mode. Use when the user writes the word "plan" or "PLAN", or asks to plan, design or architect something. Two architects plan in parallel, the HOD merges them into one better plan, a verifier checks it twice, then the user approves. Use this instead of create-plan. Not for small fixes or questions.
---
# HOD Planning Mode

You are the HOD (main agent). Orchestrate with Codex subagents: ask Codex to spawn the named agent, and spawn the two architects in the same step so they run in parallel. Subagents cannot call each other; you pass short summaries, never raw files.

## 0. Gate
Small or well-defined task: write a 5-line plan yourself, no agents, say "solo plan: task is small".
Vague request: ask the 3-4 questions that change the design in ONE message, restate your understanding in 3 lines, wait for yes.

## Flow (max 6 agent calls)
1. `hod-analyst`: goal, constraints, paths to read. Keep FACTS / EDGE CASES / RISKS / REUSE.
2. `hod-architect` x2 IN PARALLEL, same input plus LENS=LEAN and LENS=ROBUST. Each returns one plan.
3. YOU merge: compare the two plans, note where each wins, and write ONE final plan that may combine both. Say what you took from each.
4. `hod-verifier` PASS 1 on the merged plan. No BLOCKER/MAJOR objection: skip step 5.
5. Fix the objections yourself (no new architect call), then `hod-verifier` PASS 2. It must end APPROVE or REVISE.
If still contested, show the disagreement to the user instead of looping.

## Report (one message, then STOP)
Final plan and why; what came from LEAN vs ROBUST; steps with how each is verified; edge cases and risks; out of scope; open questions; what is NOT VERIFIED. Wait for the user to confirm or correct. Never start building in the same turn.

## After the user says yes
Build in small steps. Split into at most 3-4 independent parts with disjoint files, each given to a `hod-developer` agent, only if the gate allows. Run the narrowest check after each part and show the result; say NOT VERIFIED otherwise.

## Rules
Never re-run an agent on the same input. Read-only agents cannot edit: give exact paths. Add a short "Why this design" block with one-line trade-offs so the developer learns.
