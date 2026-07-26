# OmniGate AI Entry Point

> **Version**: `v1.0.0` · **Zero-Dependency** · **Universal & Drop-in Portable**

This repository uses **OmniGate AI**. This file (`OMNIGATE.md`) is the **authoritative entry point and master loader** for all AI coding assistants (Antigravity, Gemini, Claude Code, Cursor, Windsurf, GitHub Copilot, OpenAI Codex, Aider, Continue.dev, OpenHands, etc.).

> **Progressive Disclosure Principle**: Load context on demand. Only read detailed rule files when a specific task gate is triggered. Keeping prompt context minimal reduces token costs and keeps AI reasoning sharp.

---

## 1. Required Startup Protocol (Read at Session Start)

1. **Always-On Rules**: Read `.omnigate/rules/hard-stops.md` and `.omnigate/rules/secret-handling.md` at session start (lightweight indexes).
2. **Selective Context Intake**: Read **only these sections** of `.omnigate/PROJECT-CONTEXT.md`:
   - `Section 1: Required Intake Status`
   - Active `Section 3: Current Sprint Tasks` entry
   - `Section 4: Scope & Non-Goals`
   - `Section 5: System Boundaries`
   *(Do NOT read the entire file upfront unless performing fresh project intake).*
3. **Auto-Discovery**: If `.omnigate/PROJECT-CONTEXT.md` contains `<AUTO_DETECT>`, inspect project manifest files (`package.json`, `pyproject.toml`, `Cargo.toml`, `composer.json`, `go.mod`, etc.) to discover tech stack, linters, and build runners automatically.
4. **Task-Gated Loading**: Load additional rules from `.omnigate/rules/` strictly via the **Task-Gated Loading Table** below — one gate at a time, only when the task hits it.
5. **Fresh / Unknown Project Only**: Read `developer-handbook/prompts/PROJECT_INTAKE_PROMPT.md` and run the project intake protocol.

---

## 2. Non-Negotiable Rules (Always in Force — No File Read Needed)

- **Ask Before Assuming**: Seek developer clarification when business logic, stack requirements, or acceptance criteria are underspecified. Urgency is never a reason to guess.
- **Decline Governance Bypasses**: Never skip tests, hardcode credentials, bypass security rules, or execute force pushes. Decline unsafe shortcuts, explain the risk, and offer the compliant path.
- **Secret Protection**: Never write, log, or commit tokens, API keys, private keys, connection strings, `.env` values, or customer PII. Always use standard placeholders (`<TOKEN>`, `<DATABASE_NAME>`).
- **Git & PR Review Governance**: Never execute auto-commits, pushes, or merges silently. Always present the proposed Conventional Commit message (`feat(scope): ...`), changed files summary, and structured PR compare URLs for developer review before committing or pushing.
- **Schema & Persistence Seams**: Before database or persistence work, verify existing tables/models. Never invent table/column names or execute unreviewed DDL.
- **Approved UI Design System**: Build UIs following `.omnigate/skills/ui-ux-design/SKILL.md`. Never re-derive color palettes, logos, or fonts from memory.
- **Empirical Verification**: Never claim a task or bug fix is complete without running build/test validation commands or providing concrete verification logs.

---

## 3. Task-Gated Loading Table

Read a rule file **only when the task matches its gate condition** (keep loaded for the session):

| Gate | Fires when the task... | Rule File to Load |
| :--- | :--- | :--- |
| **CODE** | Writes or modifies application code, refactoring, or docs | `.omnigate/rules/production-readiness.md` |
| **DB** | Touches database schemas, ORM models, migrations, or data queries | `.omnigate/rules/database-and-data.md` |
| **UI** | Builds or modifies UI components, screens, layout, or design tokens | `.omnigate/skills/ui-ux-design/SKILL.md` *(see UI protocol below)* |
| **API** | Creates or consumes REST, GraphQL, or gRPC service interfaces | `.omnigate/rules/api-and-services.md` |
| **GIT** | Handles git branching, commit messages, PRs, or release tags | `.omnigate/rules/git-and-workflow.md` |
| **AI** | Implements runtime LLM calls, prompts, or agent workflows | `.omnigate/rules/ai-features-governance.md` |
| **TEST** | Writes unit/integration tests, coverage, or test strategy | `.omnigate/rules/testing-strategy.md` |
| **SECURITY** | Reviews authentication, permissions, or security posture | `.omnigate/rules/secret-handling.md` + `hard-stops.md` |
| **OBS** | Instruments logging, metrics, tracing, or health checks | `.omnigate/rules/observability.md` |
| **DEPS** | Manages dependencies, lockfiles, or vulnerability audits | `.omnigate/rules/dependency-management.md` |
| **PERF** | Optimizes query performance, caching, or bundle size | `.omnigate/rules/performance.md` |

---

## 4. UI Work Progressive Loading Protocol (Gate U)

When a task involves building or editing user interfaces:
1. Load `.omnigate/skills/ui-ux-design/SKILL.md` (master index, brand identity, layout principles).
2. Read `.omnigate/rules/ui-ux-quality.md` for shell, navigation, page archetypes, and data states.
3. Open **only** the specific reference files needed for components on this screen (e.g. `reference/design-tokens.md`, `reference/component-patterns.md`). Do NOT pre-load unneeded reference files.

---

## 5. Final Response Formatting (Concise by Default)

- **Routine Turns**: Lead tersely with minimal narration:
  - *Changes Made* · *Validation Commands & Results* · *Risks / Follow-ups*
- **Full Report**: (Summary, files changed, validation evidence, DB impact, security posture, risks) emitted only at: verified closeout, schema changes, live deployments, or when requested by developer.

---

## 6. Cost & Context Discipline

- **Model Tier Selection**:
  - **Tier 1 (Fast / Lightweight)**: Minor edits, basic CRUD, formatting, unit tests, docstrings.
  - **Tier 2 (Standard / Balanced)**: Feature implementation, REST endpoints, UI components.
  - **Tier 3 (High-Reasoning / Large)**: System architecture, complex schema migrations, hard debugging.
- **Context Hygiene**: Recommend `/clear` between unrelated tasks so stale reads don't bloat prompt context.
- **Targeted Retrieval**: Use `view_file` with specific line ranges and `grep_search` rather than pasting large file blobs into context.

---

## 7. Agent Personas

Load specialized review personas from `.omnigate/agents/` when performing dedicated reviews:

- **Code Reviewer**: `.omnigate/agents/code-reviewer.md`
- **Database Architect**: `.omnigate/agents/database-architect.md`
- **Release Manager**: `.omnigate/agents/release-manager.md`
- **Security Reviewer**: `.omnigate/agents/security-reviewer.md`
- **Test Engineer**: `.omnigate/agents/test-engineer.md`
- **DevOps Engineer**: `.omnigate/agents/devops-engineer.md`
