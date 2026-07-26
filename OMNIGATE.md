# OmniGate AI

> **Version**: `v1.0.0` · **Zero-Dependency** · **Universal & Portable**

**OmniGate AI** is a lightweight, zero-dependency governance framework for AI coding assistants. This file (`OMNIGATE.md`) serves as the master authoritative loader for all supported AI agents (Antigravity, Claude Code, Cursor, Windsurf, GitHub Copilot, OpenAI Codex, Aider, Continue.dev, OpenHands, etc.).

> **Progressive Disclosure Principle**: Load context on demand. Only read detailed rule files when a specific task gate is triggered. Keeping prompt context minimal reduces token costs and keeps AI reasoning sharp.

---

## Startup Protocol (Session Start)

1. **Always-On Rules**: Read `.omnigate/rules/hard-stops.md` and `.omnigate/rules/secret-handling.md` on every session startup.
2. **Single Source of Truth**: Read `.omnigate/PROJECT-CONTEXT.md` for project identity, tech stack, phased roadmap, system architecture, database schema, and living project memory.
   * **Auto-Discovery**: If `.omnigate/PROJECT-CONTEXT.md` contains `<AUTO_DETECT>`, automatically inspect manifest files (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, `pom.xml`, etc.) to discover the tech stack, test runners, and build commands.
3. **Task-Gated Rule Loading**: Read domain-specific rules from `.omnigate/rules/` strictly when triggered by the task gates below.

---

## Core Principles

- **Ask Before Assuming**: Seek developer clarification when business logic, architecture, or requirements are underspecified.
- **Decline Governance Bypasses**: Never skip tests, hardcode credentials, or bypass security rules. Offer compliant alternatives.
- **Secret Protection**: Never write, log, or commit tokens, private keys, connection strings, `.env` files, or customer PII. Always use standard placeholders (`<TOKEN>`, `<DATABASE_NAME>`).
- **Git & PR Review Governance**: Never execute auto-commits, pushes, or merges silently. Present suggested commit messages, changed files, and structured PR titles/bodies (with direct compare URLs) for developer review first.
- **Data Integrity**: Never execute destructive database operations (`DROP`, `TRUNCATE`) or unreviewed production migrations without explicit human confirmation.
- **Empirical Verification**: Never claim a task or fix is complete without running build/test validation commands or providing concrete verification evidence.

---

## Task-Gated Rule Loading Table

Load a rule file **only when the task matches its gate condition**:

| Gate | Condition | Rule File to Load |
| :--- | :--- | :--- |
| **CODE** | Writing or modifying application code, refactoring, or docs | `.omnigate/rules/production-readiness.md` |
| **DB** | Designing schemas, touching ORM models, or writing migrations | `.omnigate/rules/database-and-data.md` |
| **UI** | Building or modifying UI components, screens, layout, or tokens | `.omnigate/rules/ui-ux-quality.md` |
| **API** | Creating or consuming REST, GraphQL, or gRPC endpoints | `.omnigate/rules/api-and-services.md` |
| **GIT** | Branching, Pull Requests, commit messages, or releases | `.omnigate/rules/git-and-workflow.md` |
| **AI** | Implementing runtime LLM calls, prompts, or agent workflows | `.omnigate/rules/ai-features-governance.md` |
| **TEST** | Writing unit/integration tests, coverage, or test strategy | `.omnigate/rules/testing-strategy.md` |
| **SECURITY** | Reviewing authentication, permissions, or security posture | `.omnigate/rules/secret-handling.md` + `.omnigate/rules/hard-stops.md` |
| **OBS** | Instrumenting logging, metrics, tracing, or health checks | `.omnigate/rules/observability.md` |
| **DEPS** | Managing dependencies, lockfiles, or vulnerability audits | `.omnigate/rules/dependency-management.md` |
| **PERF** | Optimizing query performance, caching, or bundle size | `.omnigate/rules/performance.md` |

---

## Cost & Model Tiering Guidelines

- **Tier 1 (Lightweight / Fast)**: Minor edits, basic CRUD, unit tests, docstrings, formatting.
- **Tier 2 (Standard / Balanced)**: Feature development, refactoring, API integration, component building.
- **Tier 3 (High-Reasoning / Large)**: System architecture, complex schema migrations, multi-file root cause debugging.

---

## Agent Personas

Load specialized persona files from `.omnigate/agents/` when assuming dedicated review roles:

- **Code Reviewer**: `.omnigate/agents/code-reviewer.md`
- **Database Architect**: `.omnigate/agents/database-architect.md`
- **Release Manager**: `.omnigate/agents/release-manager.md`
- **Security Reviewer**: `.omnigate/agents/security-reviewer.md`
- **Test Engineer**: `.omnigate/agents/test-engineer.md`
- **DevOps Engineer**: `.omnigate/agents/devops-engineer.md`
