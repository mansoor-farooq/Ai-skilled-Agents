<div align="center">

# 🧠 AI Skilled Agents

### AGENTS.md rules, agent skills and an HOD planning team for Codex and Antigravity (Gemini), with optional Claude Code support

**Make your AI coding agent plan first, compare two real designs, verify with evidence, and stop saying "done" when it is not. One-click install, no hooks, no network calls.**

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
![Skills](https://img.shields.io/badge/skills-16-blue)
![Agents](https://img.shields.io/badge/HOD%20agents-analyst%20%7C%20architect%20%7C%20verifier%20%7C%20developer-purple)
![Tools](https://img.shields.io/badge/tools-Codex%20%7C%20Antigravity%20(Claude%20Code%20opt--in)-orange)
![Platform](https://img.shields.io/badge/platform-Windows%20%2B%20PowerShell-lightgrey)
![Hooks](https://img.shields.io/badge/hooks-none-success)

[Install](#-install-in-one-minute) · [HOD team](#-hod-planning-team) · [Skills](#-the-16-skills) · [Any drive](#-any-drive-any-folder) · [Tested](#-what-was-tested) · [FAQ](#-faq) · [Roadmap](#-roadmap)

</div>

---

## Why this exists

AI coding agents (OpenAI Codex, Google Antigravity / Gemini, Claude Code and any tool that reads `AGENTS.md`, `GEMINI.md` or `CLAUDE.md`) are fast, but common habits hurt real projects:

- they say **"done"** without running a single test,
- they pick the **first idea** instead of comparing approaches,
- they write **deprecated or outdated code** for your stack,
- they **re-read the whole repo** and burn tokens,
- they skip **edge cases, security and load**,
- they start building before you approved a plan.

**AI Skilled Agents** is a small, readable kit of **global rules**, **on-demand agent skills** and **planning sub-agents** that pushes your agent toward the habits of a careful senior engineer. Plain text files. Nothing that can block your chat.

> Honest note: rules are instructions, not a lock. They improve habits; they do not guarantee bug-free code. See [Limits](#-honest-limits).

## ✨ Highlights

| | |
|---|---|
| 🧑‍💼 **HOD planning team** | Say **plan**. An analyst gathers facts, **two architects plan in parallel** (LEAN and ROBUST), the main agent merges them into one better plan, a verifier checks it twice, **you approve** before anything is built. |
| 🧰 **16 on-demand skills** | Debugging, code review, tests, architecture, safe change, security, plus backend API, database, ERP flows, workflows, auth/RBAC, DevOps, performance. Loaded only when the task needs them. |
| 🎯 **Automatic skill choice** | You never name a skill. Each skill has a short trigger description, so the agent picks the matching one (UI, backend, database, ERP, workflow, auth, devops, performance). |
| 🪙 **Token discipline** | Work alone by default. Agents are spawned only for real design, research or risky review. The always-on HOD block is under 1 KB (the global rules block is about 9 KB); skills and agents load on demand. |
| 💾 **Any drive, any folder** | Tools installed on `D:`, `E:` or a custom path are supported with `-CodexDir`, `-GeminiDir`, `-ClaudeDir`. |
| 🛡️ **Safe installer** | Backs up your files, updates in place (no duplicates), `-Uninstall` removes only what it added. |

---

## ⚡ Install in one minute

```powershell
git clone https://github.com/mansoor-farooq/Ai-skilled-Agents.git
cd Ai-skilled-Agents
.\install.ps1
```

Or double-click **`install.cmd`**. Then open a **new chat** in each tool so the rules load.

| Option | Command |
|---|---|
| Default: Codex + Antigravity (Claude Code is **not** touched) | `.\install.ps1` |
| Codex only / Antigravity only | `-Target codex` / `-Target antigravity` |
| Claude Code too (opt-in, see token note) | `-Target all` or `-Target claude` |
| Tools live on other drives | `.\install.ps1 -CodexDir D:\tools\codex -GeminiDir E:\ai\gemini -ClaudeDir E:\ai\claude` |
| Remove everything it added | `.\install.ps1 -Uninstall` |
| Dry run in a throwaway folder | `.\install.ps1 -HomeDir C:\temp\fakehome` |

**Safe by design**
- Your existing rule files are **kept** and **backed up** (`*.bak-superrules-<time>`, `*.bak-hod-<time>`).
- Rules live inside marker comments, so re-running **updates in place** instead of duplicating.
- `-Uninstall` removes only what this kit added.
- The installer is one short PowerShell script: read it before you run it.

### For an AI agent asked to "install this repo"

Windows only (PowerShell). Run exactly:

```powershell
git clone https://github.com/mansoor-farooq/Ai-skilled-Agents.git
cd Ai-skilled-Agents
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

This installs Codex and Antigravity only and leaves Claude Code untouched. If a tool is not under the user's home folder, add `-CodexDir`, `-GeminiDir` or `-ClaudeDir` with its real path (ask the user if unsure). Then tell the user to open a **new chat** in each tool. Do not edit files outside the paths the installer prints.

---

## 🧑‍💼 HOD planning team

**HOD = head of department.** Small tasks (a typo, one bug, a question) are done by one agent, no team. When you write the word **plan** (or ask to design or architect something), the HOD flow runs:

```
You: "plan: <what you want>"
        │
        ▼
 hod-analyst ──► facts, edge cases, risks, existing projects to reuse
        │
        ├──► hod-architect (LEAN)   ─┐   two independent plans, in parallel
        └──► hod-architect (ROBUST) ─┘
                     │
                     ▼
        Main agent compares both and writes ONE merged plan
                     │
                     ▼
        hod-verifier  PASS 1 (attack)  →  fix  →  PASS 2 (sign-off)
                     │
                     ▼
        You review: correct it, or say "yes, proceed"
                     │
                     ▼
        Build in small verified steps (Codex: hod-developer agents)
```

| Tool | What is installed |
|---|---|
| **Codex** | 4 agents in `agents/*.toml` (analyst, architect, verifier, developer), `hod-plan` skill, rules block in `AGENTS.md` |
| **Antigravity** | 3 agents in `agents/*.md`, `hod-plan` skill, rules block in `GEMINI.md` |
| **Claude Code** (opt-in only: `-Target claude` or `all`) | 3 agents, `plan-pro` skill, rules block in `CLAUDE.md`, `selftest.ps1` |

**Why Claude Code is opt-in:** sub-agent teams multiply token use, and Claude Code already plans well on its own. The default install leaves `~/.claude` completely untouched. Install it there only if you want it.

Cost rules baked in: agents are read-only until you approve, reports stay under 40 lines, no agent is re-run on the same input, at most 6 agent calls per plan.

---

## 🧰 The 16 skills

Skills are loaded **only when needed**, so they cost almost no tokens the rest of the time.

### Build
| Skill | Use it when |
|---|---|
| `hod-backend-api` | REST/GraphQL endpoints, validation, error format, versioning (Node, .NET, Python, any stack). |
| `hod-database-design` | Schemas, keys, indexes, migrations, money and time types, multi-tenant data. |
| `hod-erp-flows` | Accounting, ledgers, invoices, inventory, purchasing, approvals, audit trail, reconciliation. |
| `hod-workflow-engine` | State machines, background jobs, queues, retries, idempotency, approval flows. |
| `hod-auth-rbac` | Login, sessions, JWT/OAuth, roles, permissions, multi-tenant access control. |
| `hod-devops-release` | CI/CD, Docker, environments, deploy, rollback, monitoring. |
| `hod-performance` | Slow pages, queries or APIs: measure first, fix the biggest cost, report before/after. |

### Think and check
| Skill | Use it when |
|---|---|
| `sr-debugging` | A bug has an unclear cause: reproduce, hypothesize, prove root cause, fix, add a regression test. |
| `sr-code-review` | A ranked review (blocker / should fix / nit) for correctness, security, performance, tests. |
| `sr-test-strategy` | Deciding what to test: pyramid, edge cases, tenant isolation, load targets, flaky tests. |
| `sr-architecture-decision` | Architecture or data-model choices: two options, comparison table, recommendation, ADR. |
| `sr-safe-change` | Refactors, migrations, dependency upgrades, anything touching money, stock or ledgers. |
| `sr-security-testing` | Defensive testing of **your own** apps: OWASP checklist, tenant isolation, prompt-injection tests. |
| `sr-reverse-engineering` | Understand existing software, write a spec (`OBSERVED` vs `INFERRED`), rebuild it in your own code. |
| `sr-reference-clone` | Borrow code or flows from an open-source project: clone separately, check the license, bring pieces over one by one. |
| `sr-planner-handoff` | One agent plans, another executes: stay in scope, report with evidence. |

UI and design skills are not duplicated here; this kit works alongside the design skills you already have.

---

## 🎁 Global rules (`CORE_RULES.md`)

| Area | What the agent is told to do |
|---|---|
| **Honesty** | Never say done/fixed/working without running verification this turn. Show real output. Say `NOT VERIFIED` when something could not be run. |
| **Research first** | Read the code and callers before editing. Look up version-sensitive facts instead of guessing. |
| **Two-plan rule** | For design and architecture, write **two genuinely different plans**, compare them in a table, then recommend one. |
| **Edge cases and future impact** | Empty/huge input, concurrency, partial failure, migrations, tech debt, what breaks later. |
| **Small verified steps** | Smallest change, tests with the change, never weaken a test to make it pass. |
| **QA gate** | Security, performance and load, reliability, accessibility, self-review of the diff. |
| **Token discipline** | Search before reading, read line ranges, batch commands, no re-reading, effort scaled to risk. |
| **Modern code only** | Detect the real runtime versions, avoid deprecated APIs. |
| **Interview first** | For new products, ask the few questions that change the design, then restate understanding. |
| **Project rules win** | Your project's own `AGENTS.md` / `CLAUDE.md` / handoff files override the global rules. |

A helper script, `clone-reference.ps1`, clones a public repo into a **separate reference folder** (no `.git`, nothing linked to your project) and records the commit and license.

---

## 🔍 Before / after (illustrative)

An **example of the behavior the rules aim for**, not a measured benchmark.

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

## 💾 Any drive, any folder

Not everyone keeps their tools on `C:`. The installer takes the real folder of each tool:

```powershell
.\install.ps1 -CodexDir "D:\tools\my codex" -GeminiDir "E:\ai\gemini" -ClaudeDir "E:\ai\claude"
```

Resolution order for each tool: **explicit parameter** → environment variable (`CODEX_HOME`, `CLAUDE_CONFIG_DIR`) → `<home>\.codex`, `<home>\.gemini`, `<home>\.claude`. Environment variables are ignored when you pass `-HomeDir`, so a test run can never touch your real folders. The kit itself can live anywhere, including paths with spaces.

## 🧭 How it works

```
You ──► agent reads global rules (AGENTS.md / GEMINI.md / CLAUDE.md) ──► project rules override
                │
                ├─► loads ONE skill only when the task needs it (backend, database, ERP, ...)
                └─► word "plan" ──► HOD team (analyst → 2 architects → merge → verifier → you)
```

Installed locations (defaults): Codex `~/.codex/{AGENTS.md,agents,skills}`, Antigravity `~/.gemini/{GEMINI.md,agents,skills,config/skills}`, Claude Code `~/.claude/{CLAUDE.md,agents,skills,hod}`, helper scripts `~/.super-rules-kit/scripts/`.

---

## ✅ What was tested

Run from a **fresh clone of the pull-request branch** on Windows 10, with the kit in a folder name containing spaces on `E:`:

| Scenario | Result |
|---|---|
| Windows PowerShell 5.1 (what `install.cmd` uses), kit on `E:`, home on `D:` | exit 0, agents present for all three tools |
| PowerShell 7, tool folders on `D:` and `E:`, home on `C:` | exit 0, nothing leaked into the home folder |
| `CODEX_HOME` and `CLAUDE_CONFIG_DIR` environment variables | installed to those folders, Claude `selftest` `ALL PASS` |
| `-HomeDir` given while those variables are set | variables ignored (safe test mode) |
| Re-run the installer | no new backups, no duplicate blocks |
| `-Uninstall` | no kit files left behind |

**Not tested:** macOS / Linux, and the live chat behavior of every tool (for example how often a model picks the best skill). Treat those as unverified.

---

## 🔐 Security and licensing stance

- `sr-security-testing` is for **your own apps, localhost, staging and labs**. It does not cover attacking systems you do not own or are not authorized to test.
- `sr-reference-clone` respects licenses: permissive code (MIT / BSD / Apache) keeps its notice in a `THIRD_PARTY_NOTICES` file; copyleft code (GPL / AGPL) is re-implemented rather than pasted into closed products; code with no license is inspiration only.
- The kit contains **no third-party source code** and installs **no hooks or network calls**.

## ⚠️ Honest limits

- Rules are **instructions, not enforcement**. A model can still ignore them or make mistakes.
- No promise of fewer bugs or a fixed token saving; results depend on the model and your project.
- This kit does not change what a model's own safety policy allows.
- Windows + PowerShell for now. See the roadmap.

---

## ❓ FAQ

**How do I make Codex or Antigravity follow engineering rules every time?** Global instruction files (`AGENTS.md`, `GEMINI.md`) are read at the start of each chat. This kit installs a compact, tested block there and keeps your existing content.

**Does it work with Claude Code subagents?** Yes, but only if you opt in (`-Target claude`). It is off by default because sub-agent teams use many tokens.

**How does it reduce token use?** Work alone by default, read line ranges instead of whole files, load one skill at a time, cap agent reports at 40 lines, never re-run an agent on the same input. No fixed saving is promised.

**Will it slow my agent down?** Effort is scaled to risk: typos and one-line fixes skip the ceremony; design and risky changes get the full workflow.

**Does it use hooks or plugins?** No. Plain text rules, agent files and skill folders, so nothing can block a chat.

**Can I edit the rules?** Yes. Edit `CORE_RULES.md`, `hod/*`, or any `skills/*/SKILL.md`, then run `install.ps1` again.

**Which tools does it support?** Codex and Antigravity (Gemini) are installed by default; Claude Code is opt-in. Any tool that reads `AGENTS.md`-style rules can use `CORE_RULES.md` and the skill files directly.

**Is it affiliated with an AI vendor?** No. Product names are used only to describe compatibility.

---

## 🗺️ Roadmap

- [ ] macOS / Linux installer
- [ ] Rule packs per stack (Next.js, Flutter, .NET, Python)
- [ ] More skills: incident response, API integration, data migration
- [ ] Example projects showing the HOD plan → build workflow end to end

Ideas and issues are welcome: open an [issue](https://github.com/mansoor-farooq/Ai-skilled-Agents/issues).

---

## 🤝 Contributing

1. Fork and branch.
2. Keep skills short and concrete (the agent pays tokens to read them).
3. Test your change with `.\install.ps1 -HomeDir C:\temp\fakehome`.
4. Open a pull request describing the problem the change solves.

## 📄 License

[MIT](LICENSE). Not affiliated with any AI-tool vendor.

<sub>Keywords: AI coding agent rules, AGENTS.md, GEMINI.md, CLAUDE.md, OpenAI Codex, Google Antigravity, Gemini CLI, Claude Code, subagents, agent skills, SKILL.md, multi-agent planning, planner architect verifier, code review agent, prompt engineering, code quality, verification, test-driven AI, developer productivity, token savings, prompt injection testing, ERP, SaaS, RBAC, workflow engine.</sub>
