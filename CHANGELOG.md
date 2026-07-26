# Changelog

All notable changes to **OmniGate AI** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.0.0] - 2026-07-26

### Added
- **Initial Public Release of OmniGate AI**
- **Master Authoritative Loader (`OMNIGATE.md`)**: Progressive context loader supporting task-gated disclosure to keep prompt windows lightweight.
- **Consolidated Single-File Context (`.omnigate/PROJECT-CONTEXT.md`)**:
  - Single source of truth combining project identity, tech stack auto-discovery, phased roadmap (Mermaid `gantt`), system architecture (Mermaid `graph TD`), database ERD schema (Mermaid `erDiagram`), and living project memory (ADRs & gotchas).
- **12 Core Governance Rules** (`.omnigate/rules/`):
  - `hard-stops.md` (Universal non-negotiable safety rules)
  - `secret-handling.md` (Secret protection & placeholder standards)
  - `production-readiness.md` (Code quality & empirical verification)
  - `database-and-data.md` (Schema inspection & migration safety)
  - `ui-ux-quality.md` (Design tokens, 4 data-driven UI states, WCAG AA)
  - `api-and-services.md` (Structured API contracts, error payloads, resilience)
  - `git-and-workflow.md` (Branching model, Conventional Commits, PR standards)
  - `ai-features-governance.md` (Prompt injection defense, LLM token budgets)
  - `testing-strategy.md` (Test pyramid, fixture isolation, coverage)
  - `observability.md` (Structured logging, correlation IDs, health check endpoints)
  - `dependency-management.md` (Lockfile discipline, vulnerability audits)
  - `performance.md` (N+1 query prevention, caching strategies, pagination)
- **6 Structured Agent Personas** (`.omnigate/agents/`):
  - Code Reviewer (`code-reviewer.md`)
  - Database Architect (`database-architect.md`)
  - Release Manager (`release-manager.md`)
  - Security Reviewer (`security-reviewer.md`)
  - Test Engineer (`test-engineer.md`)
  - DevOps Engineer (`devops-engineer.md`)
- **Organized Assistant Adapters** (`adapters/`): Pre-packaged adapters for Antigravity/Gemini, Claude Code, Cursor, Windsurf, GitHub Copilot, OpenAI Codex CLI, Aider, and Continue.dev.
- **Automated Installers with Interactive Wizard & Secret Shielding**:
  - `npx omnigate-ai` interactive setup wizard (`bin/cli.js`, `package.json`)
  - One-line PowerShell installer (`install.ps1`)
  - One-line Bash installer (`install.sh`)
  - **Auto-Secret Shielding**: Installers automatically append secret protection rules (`.env*`, `*.pem`, `*.key`, `secrets.*`) to the target project's `.gitignore`.
- **Pre-Commit Hook Safeguard** (`.omnigate/hooks/pre-commit`): Optional git hook script blocking commits containing staged secrets or unverified code.
- **Human Developer Handbook** (`developer-handbook/`): Onboarding guides, do/don't reference table, prompt caching & cost routing guide, and daily session start/handoff/intake prompts.
- **Production Infrastructure**: `.gitignore`, `.editorconfig`, `LICENSE` (MIT), `QUICKSTART.md`, `README.md`.
