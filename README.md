<div align="center">

# 🧠 AI Skilled Agents

### Pro engineering rules and on-demand skills for AI coding agents

**Make your coding agent plan first, compare real options, verify with evidence, and stop saying "done" when it is not.**

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
![Skills](https://img.shields.io/badge/skills-9-blue)
![Platform](https://img.shields.io/badge/platform-Windows%20%2B%20PowerShell-lightgrey)
![Hooks](https://img.shields.io/badge/hooks-none-success)
![Install](https://img.shields.io/badge/install-1%20click-orange)

[Quick start](#-quick-start) · [What you get](#-what-you-get) · [Skills](#-the-9-skills) · [Before / after](#-before--after-illustrative) · [FAQ](#-faq) · [Roadmap](#-roadmap)

</div>

---

## Why this exists

AI coding agents (Codex, Antigravity / Gemini, and similar tools that read `AGENTS.md` or `GEMINI.md`) are fast, but common habits hurt real projects:

- they say **"done"** without running a single test,
- they pick the **first idea** instead of comparing approaches,
- they write **deprecated or outdated code** for your stack,
- they **re-read the whole repo** and burn tokens,
- they skip **edge cases, security and load**.

**AI Skilled Agents** is a small, readable pack of **global rules** and **on-demand skills** that pushes your agent toward the habits of a careful senior engineer. No plugins, no hooks, no network calls, nothing that can block your chat.

> Honest note: rules are instructions, not a lock. They improve habits; they do not guarantee bug-free code. See [Limits](#-honest-limits).

---

## ⚡ Quick start

```powershell
git clone https://github.com/mansoor-farooq/Ai-skilled-Agents.git
cd Ai-skilled-Agents
.\install.ps1
```

Or double-click **`install.cmd`**. Then open a **new chat** in your AI tool so the rules load.

| Option | Command |
|---|---|
| Everything (default): Codex, Antigravity, Claude Code | `.\install.ps1` |
| Codex + Antigravity only | `.\install.ps1 -Target both` |
| Claude Code only (HOD agents, `plan-pro`, rules in `~\.claude`) | `.\install.ps1 -Target claude` |
| Codex only | `.\install.ps1 -Target codex` |
| Antigravity only | `.\install.ps1 -Target antigravity` |
| Remove everything it added | `.\install.ps1 -Uninstall` |
| Dry run in a throwaway folder | `.\install.ps1 -HomeDir C:\temp\fakehome` |

### HOD team mode (planning with agents)

Installed for Codex, Antigravity and Claude Code. Small tasks are done by one agent. When you write the word **plan**, the HOD flow runs: an analyst gathers facts, **two architects plan in parallel** (LEAN and ROBUST), the main agent merges them into one plan, a verifier checks it twice, and you approve before anything is built.

Also installed: backend, database, ERP, workflow, auth, devops and performance skills. Agents pick the matching skill from its description, so you never name a skill.

### For an AI agent asked to "install this repo"

Windows only (PowerShell). Run exactly:

```powershell
git clone https://github.com/mansoor-farooq/Ai-skilled-Agents.git
cd Ai-skilled-Agents
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

Then tell the user to open a **new chat** in each tool. To check, run `powershell -File $env:USERPROFILE\.claude\hod\selftest.ps1` (expects `ALL PASS`). Do not edit files outside the paths the installer prints.

**Safe by design**
- Your existing rule files are **kept** and **backed up** (`*.bak-superrules-<time>`).
- The rules live inside marker comments, so re-running **updates** instead of duplicating.
- `-Uninstall` removes only what this kit added.
- The installer is a short PowerShell script: read it before you run it.

---

## 🎁 What you get

### 1. Global rules (`CORE_RULES.md`)
| Area | What the agent is told to do |
|---|---|
| **Honesty** | Never say done/fixed/working without running verification this turn. Show real output. Say `NOT VERIFIED` when something could not be run. |
| **Research first** | Read the code and callers before editing. Look up version-sensitive facts instead of guessing. |
| **Two-plan rule** | For design and architecture, write **two genuinely different plans** (for example SaaS multi-tenant vs per-client install), compare them in a table, then recommend one. |
| **Edge cases and future impact** | Empty/huge input, concurrency, partial failure, migrations, tech debt, what breaks later. |
| **Small verified steps** | Smallest change, tests with the change, never weaken a test to make it pass. |
| **QA gate** | Security, performance and load, reliability, accessibility, self-review of the diff. |
| **Token discipline** | Search before reading, read line ranges, batch commands, no re-reading, effort scaled to risk. |
| **Modern code only** | Detect the real runtime versions, avoid deprecated APIs, current idioms per language. |
| **Interview first** | For new products, ask the few questions that change the design, then restate understanding. |
| **Project rules win** | Your project's own `AGENTS.md` / `CLAUDE.md` / handoff files override the global rules. |

### 2. Nine on-demand skills
Skills are loaded **only when needed**, so they cost no tokens the rest of the time.

### 3. A helper script
`clone-reference.ps1` clones a public repo into a **separate reference folder** (no `.git`, nothing linked to your project) and records the commit and license.

---

## 🧰 The 9 skills

| Skill | Use it when |
|---|---|
| `sr-debugging` | A bug has an unclear cause: reproduce, hypothesize, prove root cause, fix, add a regression test. |
| `sr-code-review` | You want a ranked review (blocker / should fix / nit) of a diff for correctness, security, performance, tests. |
| `sr-test-strategy` | Deciding what to test: pyramid, edge cases, tenant isolation, load targets, flaky tests. |
| `sr-architecture-decision` | Architecture, data model or product-model choices: two options, comparison table, recommendation, ADR. |
| `sr-safe-change` | Refactors, database migrations, dependency upgrades, anything touching money, stock or ledgers. |
| `sr-security-testing` | Defensive testing of **your own** apps: OWASP checklist, tenant isolation, prompt-injection test suites for your own LLM features. |
| `sr-reverse-engineering` | Understand how existing software behaves, write a spec (`OBSERVED` vs `INFERRED`), rebuild it in your own code, prove the match. |
| `sr-reference-clone` | Borrow code or flows from an open-source project: clone separately, check the license, bring pieces over one by one. |
| `sr-planner-handoff` | One agent (or a lead engineer) plans, another executes: stay in scope, report with evidence. |

---

## 🔍 Before / after (illustrative)

This is an **example of the behavior the rules aim for**, not a measured benchmark.

**Without rules** (typical):
> I've fixed the login bug. The issue was in the session handler. ✅ Done!

**With rules:**
> **Root cause:** `refreshSession()` ignores the expiry when `remember=true`.
> **Options:** (A) check expiry in the handler, (B) move expiry into the token validator. Chose B: one place for all routes.
> **Changed:** `auth/validate.ts`, `auth/session.ts`
> **Verified:** `npm test auth` → 14 passed, 0 failed (new regression test fails before the fix, passes after)
> **Not verified:** mobile client refresh flow
> **Risks:** existing long-lived tokens expire at next refresh

---

## 🧭 How it works

```
You ──► agent reads CORE_RULES.md (global)  ──► project AGENTS.md / handoff overrides
                │
                └─► loads a skill only when the task needs it
                     (debugging, review, architecture, security, ...)
```

- Codex rules go to `~/.codex/AGENTS.md`, skills to `~/.codex/skills/`.
- Antigravity rules go to `~/.gemini/GEMINI.md`, skills to `~/.gemini/skills/`.
- Helper scripts go to `~/.super-rules-kit/scripts/`.

---

## 🔐 Security and licensing stance

- `sr-security-testing` is for **your own apps, localhost, staging and labs**. It does not cover attacking systems you do not own or are not authorized to test.
- `sr-reference-clone` respects licenses: permissive code (MIT / BSD / Apache) keeps its notice in a `THIRD_PARTY_NOTICES` file; copyleft code (GPL / AGPL) is re-implemented rather than pasted into closed products; code with no license is inspiration only.
- The kit contains **no third-party source code**.

---

## ⚠️ Honest limits

- Rules are **instructions, not enforcement**. A model can still ignore them or make mistakes.
- No promise of fewer bugs or a fixed token saving; results depend on the model and your project.
- This kit does not change what a model's own safety policy allows.
- Windows + PowerShell for now. See the roadmap.

---

## ❓ FAQ

**Will it slow my agent down?** Effort is scaled to risk: typos and one-line fixes skip the ceremony; design and risky changes get the full workflow.

**Does it use hooks or plugins?** No. Plain text rules and skill folders only, so nothing can block a chat.

**Can I edit the rules?** Yes. Edit `CORE_RULES.md` or any `skills/*/SKILL.md`, then run `install.ps1` again.

**Which tools does it support?** The installer targets Codex and Antigravity layouts. Any tool that reads `AGENTS.md`-style rules can use `CORE_RULES.md` and the skill files directly.

**Is it affiliated with an AI vendor?** No. Product names are used only to describe compatibility.

---

## 🗺️ Roadmap

- [ ] macOS / Linux installer
- [ ] Rule packs per stack (Next.js, Flutter, .NET, Python)
- [ ] More skills: performance profiling, API design, incident response
- [ ] Example projects showing the before / after workflow

Ideas and issues are welcome: open an [issue](https://github.com/mansoor-farooq/Ai-skilled-Agents/issues).

---

## 🤝 Contributing

1. Fork and branch.
2. Keep skills short and concrete (the agent pays tokens to read them).
3. Test your change with `.\install.ps1 -HomeDir C:\temp\fakehome`.
4. Open a pull request describing the problem the change solves.

## 📄 License

[MIT](LICENSE). Not affiliated with any AI-tool vendor.

<sub>Keywords: AI coding agent rules, AGENTS.md, GEMINI.md, Codex, Antigravity, prompt engineering, code quality, agent skills, verification, test-driven AI, developer productivity, token savings, prompt injection testing.</sub>
