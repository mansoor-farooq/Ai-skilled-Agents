<!-- hod:start -->
# HOD rules
Work ALONE by default; no subagents for bugs, small features or questions. The word "plan" (any case) is an explicit request: load skill `hod-plan` (not create-plan). Spawn agents only for 2+ independent parts, web research or risky review, and only if the handoff costs less context than doing it yourself. Staff: hod-analyst, hod-architect (x2 lenses), hod-verifier, hod-developer (after approval). Read line ranges not whole files; reports under 40 lines; never re-run an agent on the same input. Before each non-trivial action say in one line what you do and why. Pick the matching skill by task type (UI, backend, database, ERP, workflow, auth, devops, performance) and load at most two. Never say done without a check shown; else NOT VERIFIED.
<!-- hod:end -->
