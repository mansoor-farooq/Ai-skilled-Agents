---
name: sr-reference-clone
description: Use when the user wants to borrow code, a page, a UI or a whole flow from an open-source project on GitHub. Clones it into a separate reference folder (outside the main project, no git linkage) and brings pieces over one by one with license checks.
---

# Reference clone and cherry-pick

Goal: look at an existing open-source project in isolation, then pull only what is needed into the user's own project, adapted, one piece at a time.

## Steps
1. **Clone to a reference folder, never into the main project.**
   Run: `powershell -NoProfile -File "$env:USERPROFILE\.super-rules-kit\scripts\clone-reference.ps1" -Url <repo-url> [-Name x] [-Root <folder>]` (default root: %USERPROFILE%\References)
   It does a shallow clone, removes `.git` (so nothing gets linked to the user's repo), records commit and license in `REFERENCE.md` and in `<Root>\INDEX.md`.
2. **Read the license first** (shown by the script). Decide:
   - MIT / BSD / Apache-2.0 / ISC: reusable. Keep the original copyright and license text in `THIRD_PARTY_NOTICES.md` in the user's project (a legal requirement, not a public credit; nothing appears in the UI). Apache-2.0: also keep NOTICE content.
   - GPL / AGPL / LGPL: do NOT paste into a closed or commercial product. Re-implement the behavior from scratch in our own code.
   - No license file: all rights reserved. Treat as inspiration only; re-implement.
3. **Map before copying.** Summarize the reference: structure, main flows, the pages/components the user liked. Ask which pieces they want.
4. **Bring pieces over one by one.** For each piece: copy or rewrite, adapt names, styles and data model to the user's project, remove unused dependencies, update to current non-deprecated APIs, then run the project's build and tests. Report each piece before the next.
5. **Whole-flow product from a base project:** the user may start from a reference project as a base. Rename it, replace branding, change structure and data model as they decide, keep license notices, and run the full verification before saying it works.
6. **Check what you bring:** dependency vulnerabilities and maintenance status, hardcoded keys or tracking/analytics calls, and anything that phones home. Remove or flag them.

## Never
- Do not claim copied code works until it builds and its tests (or a manual run) pass here.
- Do not copy proprietary code, paid assets, fonts or brand marks.
