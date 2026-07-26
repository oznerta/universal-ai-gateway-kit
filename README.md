# OmniGate AI

> **v1.0.0** · Universal Portable Governance System for AI Coding Assistants

**OmniGate AI** is a lightweight, zero-dependency, open-source AI governance kit designed to be dropped into any project repository (Web apps, REST APIs, Mobile apps, CLI tools, Microservices, Monorepos).

Works seamlessly across **8 major AI coding assistants** with clean, organized adapter subdirectories.

---

## Table of Contents

- [Key Features](#-key-features)
- [Supported AI Assistants](#-supported-ai-assistants)
- [Architecture](#-architecture)
- [Quickstart](#-quickstart)
- [What's Included](#-whats-included)
- [Customization](#-customization)
- [License](#-license)

---

## 🌟 Key Features

- **Zero External Dependencies**: Works out of the box with any language, framework, database, or ORM — pure markdown rules, no code libraries required.
- **One-Line Remote Installers**: Install directly into any project using `npx omnigate-ai`, PowerShell, or Bash without cloning the repository.
- **Clean Folder Organization**: All assistant adapters are grouped neatly in `adapters/` subdirectories (`adapters/claude/`, `adapters/cursor/`, `adapters/windsurf/`, `adapters/antigravity/`, etc.) keeping project roots uncluttered.
- **60-Second Setup & Auto-Detection**: Auto-detects tech stack and build commands from project manifests (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, `pom.xml`).
- **Cost & Token Optimization**: Enforces progressive/lazy context loading so prompt windows stay clean and token usage stays low.
- **12 Core Governance Rules**: Production readiness, secret safety, database migrations, UI/UX, API resilience, Git workflow, AI governance, testing, observability, dependencies, and performance.
- **6 Subagent Personas**: Structured review roles (code, database, release, security, test, devops) with checklists and escalation triggers.

---

## 🤖 Supported AI Assistants

| Assistant | Adapter Location | Target Project File |
| :--- | :--- | :--- |
| **Antigravity / Gemini / OpenHands** | `adapters/antigravity/AGENTS.md` | `AGENTS.md` |
| **Claude Code** | `adapters/claude/CLAUDE.md` | `CLAUDE.md` |
| **Cursor** | `adapters/cursor/.cursorrules` | `.cursorrules` |
| **Windsurf** | `adapters/windsurf/.windsurfrules` | `.windsurfrules` |
| **GitHub Copilot** | `adapters/copilot/.github/copilot-instructions.md` | `.github/copilot-instructions.md` |
| **OpenAI Codex CLI** | `adapters/codex/CODEX.md` | `CODEX.md` |
| **Aider** | `adapters/aider/.aider.conf.yml` | `.aider.conf.yml` |
| **Continue.dev** | `adapters/continue/.continuerules` | `.continuerules` |

All adapters bootstrap the same master loader ([OMNIGATE.md](file:///OMNIGATE.md)), ensuring consistent governance regardless of which assistant is used.

---

## 🚀 Quickstart

See [QUICKSTART.md](QUICKSTART.md) for full instructions.

### Option 1: `npx` (Node / JS / TS)
```bash
npx omnigate-ai --assistant antigravity
```

### Option 2: PowerShell (Windows)
```powershell
Invoke-RestMethod -Uri "https://raw.githubusercontent.com/YOUR_USERNAME/universal-ai-gateway-kit/main/install.ps1" -OutFile "$env:TEMP\install.ps1"; & "$env:TEMP\install.ps1" -TargetDir "." -Assistant antigravity
```

### Option 3: Bash (macOS / Linux)
```bash
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/universal-ai-gateway-kit/main/install.sh | bash -s -- . --assistant antigravity
```

---

## 📦 What's Included

### Governance Rules (12 files)

| # | Rule File | Gate | Purpose |
| :-- | :--- | :---: | :--- |
| 1 | `hard-stops.md` | Startup | Universal non-negotiable safety stops |
| 2 | `secret-handling.md` | Startup | Secret safety & placeholder standards |
| 3 | `production-readiness.md` | CODE | Code quality, config safety, empirical verification |
| 4 | `database-and-data.md` | DB | Flexible data access & migration safety |
| 5 | `ui-ux-quality.md` | UI | Design tokens, data-driven states, WCAG AA |
| 6 | `api-and-services.md` | API | Clean contracts, error payloads, resilience |
| 7 | `git-and-workflow.md` | GIT | Branching, PR formatting, version tagging |
| 8 | `ai-features-governance.md` | AI | Prompt safety, injection defense, token limits |
| 9 | `testing-strategy.md` | TEST | Test pyramid, fixture isolation, coverage |
| 10 | `observability.md` | OBS | Structured logging, health checks, alerting |
| 11 | `dependency-management.md` | DEPS | Lockfiles, vulnerability scanning, license audit |
| 12 | `performance.md` | PERF | N+1 prevention, caching, pagination, lazy loading |

### Subagent Personas (6 files)

Code Reviewer · Database Architect · Release Manager · Security Reviewer · Test Engineer · DevOps Engineer

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
