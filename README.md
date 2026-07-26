# OmniGate AI

> **v1.0.0** · Universal Portable Governance System for AI Coding Assistants · Zero External Dependencies

**OmniGate AI** is a lightweight, zero-dependency, open-source AI governance framework designed to be dropped into any software repository (Web apps, REST APIs, Mobile apps, CLI tools, Microservices, Monorepos).

Works seamlessly across **8 major AI coding assistants**: **Antigravity / Gemini**, **Claude Code**, **Cursor**, **Windsurf**, **GitHub Copilot**, **OpenAI Codex CLI**, **Aider**, and **Continue.dev**.

---

## 📚 Table of Contents

- [Why OmniGate AI?](#-why-omnigate-ai)
- [Key Features](#-key-features)
- [Supported AI Assistants](#-supported-ai-assistants)
- [Architecture & Folder Structure](#-architecture--folder-structure)
- [Quickstart & Installation](#-quickstart--installation)
- [Step-by-Step Usage Workflow](#-step-by-step-usage-workflow)
- [Token Cost & Optimization Guide](#-token-cost--optimization-guide)
- [Frequently Asked Questions (FAQ)](#-frequently-asked-questions-faq)
- [License](#-license)

---

## ❓ Why OmniGate AI?

### The Problem With Monolithic AI Prompt Files
Standard AI configuration files (like massive `.cursorrules` or 50,000-token system prompts) load **all project guidelines upfront on every single turn**. This causes:
1. **Inflated Token Costs**: You pay for database, security, and UI guidelines even when fixing a simple typo or formatting code.
2. **Context Window Contamination**: Massive upfront prompts dilute the LLM's attention, causing hallucinated variable names and forgotten instructions.
3. **Vendor Lock-in**: Rules written for one editor don't work when team members switch between Antigravity, Claude Code, Cursor, or Copilot.

### The OmniGate Solution: Progressive Disclosure
OmniGate AI uses the **Principle of Progressive Disclosure**:
- Session startup loads **only 2 lightweight rules** (`hard-stops.md` and `secret-handling.md`) and your single context file (`PROJECT-CONTEXT.md`), taking under 1,500 tokens.
- Domain-specific rules (Database, API, UI, Testing, Observability, Security, Git Workflow) are loaded dynamically **only when your task triggers their specific gate**.
- **Result**: Up to **90% reduction in prompt token usage**, faster response latency, sharper reasoning, and 100% multi-assistant portability.

---

## 🌟 Key Features

- **Zero External Dependencies**: Works out of the box with any language, framework, database, or ORM — pure markdown rules, no code libraries.
- **Instant Drop-In Installation**: Install directly into any project using PowerShell, Bash, or `npx` in seconds.
- **Single Source of Truth Context (`PROJECT-CONTEXT.md`)**: Consolidates tech stack auto-discovery, phased roadmap (Mermaid `gantt`), system architecture (Mermaid `graph TD`), ERD database schema (Mermaid `erDiagram`), navigation tree, entity registry, roles & tenancy matrix, and living project memory (ADRs & gotchas).
- **UI/UX Design System Skill Suite (`.omnigate/skills/ui-ux-design/`)**: Production-grade design tokens (brand palette, surface scale, status tints, typography hierarchy, 4px/8px spacing grid, radii, shadows, WCAG AA accessibility, density modes, brand identity guidelines, and viewport-locked no-scroll component layout patterns).
- **Universal Drop-In Command Shortcuts (`.omnigate/commands/`)**: Executable chat prompts for fresh project startup (`fresh-project-start.md`), end-of-task closeout validation & PR package handoff (`verified-closeout.md`), and automated documentation (`document-code.md`).
- **Git & PR Review Governance**: Strict safety rules preventing silent commits/pushes. Enforces Conventional Commit proposals, diff summaries, and pre-formatted GitHub PR creation URLs.
- **Clean Folder Organization**: All assistant adapters are grouped neatly in `adapters/` subdirectories (`adapters/claude/`, `adapters/cursor/`, `adapters/windsurf/`, `adapters/antigravity/`, etc.) keeping project roots uncluttered.
- **Auto-Secret Shielding**: Installers automatically check and append secret protection rules (`.env*`, `*.pem`, `*.key`, `secrets.*`) to your target project's `.gitignore`.
- **Pre-Commit Hook Safeguard**: Includes an optional Git pre-commit hook script (`.omnigate/hooks/pre-commit`) that blocks commits containing staged secrets or unverified code.
- **12 Core Governance Rules**: Production readiness, secret safety, database migrations, UI/UX quality, API resilience, Git workflow, AI safety, testing, observability, dependency management, and performance.
- **6 Subagent Personas**: Structured review roles (Code Reviewer, Database Architect, Release Manager, Security Reviewer, Test Engineer, DevOps Engineer) with actionable checklists.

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

All adapters bootstrap the same master loader ([OMNIGATE.md](file:///OMNIGATE.md)), guaranteeing identical safety and quality standards across your entire engineering team.

---

## 🏗 Architecture & Folder Structure

```text
OMNIGATE.md                     ← Master Authoritative Loader (v1.0.0)
│
├── .omnigate/                  ← Core Governance Engine
│   ├── PROJECT-CONTEXT.md        ← Single Source of Truth (Stack, Roadmap, Arch, ERD, Nav Tree & ADRs)
│   ├── rules/                    ← 12 Task-Gated Governance Rule Files
│   │   ├── hard-stops.md             (Always loaded on startup)
│   │   ├── secret-handling.md        (Always loaded on startup)
│   │   ├── production-readiness.md   (CODE gate)
│   │   ├── database-and-data.md      (DB gate)
│   │   ├── ui-ux-quality.md          (UI gate)
│   │   ├── api-and-services.md       (API gate)
│   │   ├── git-and-workflow.md       (GIT gate)
│   │   ├── ai-features-governance.md (AI gate)
│   │   ├── testing-strategy.md       (TEST gate)
│   │   ├── observability.md          (OBS gate)
│   │   ├── dependency-management.md  (DEPS gate)
│   │   └── performance.md            (PERF gate)
│   ├── skills/                   ← Modular Skill Suites
│   │   └── ui-ux-design/             (Design Tokens, Brand Identity, Component Patterns, Assets)
│   ├── commands/                 ← Drop-In Command Shortcuts
│   │   ├── fresh-project-start.md
│   │   ├── verified-closeout.md
│   │   └── document-code.md
│   ├── agents/                   ← 6 Subagent Personas
│   │   ├── code-reviewer.md
│   │   ├── database-architect.md
│   │   ├── release-manager.md
│   │   ├── security-reviewer.md
│   │   ├── test-engineer.md
│   │   └── devops-engineer.md
│   └── hooks/                    ← Git Hooks & Safeguards
│       └── pre-commit                (Optional pre-commit secret blocker)
│
├── adapters/                     ← Organized Assistant Adapters
│   ├── claude/                       CLAUDE.md
│   ├── cursor/                       .cursorrules
│   ├── windsurf/                     .windsurfrules
│   ├── antigravity/                  AGENTS.md
│   ├── copilot/                      .github/copilot-instructions.md
│   ├── codex/                        CODEX.md
│   ├── aider/                        .aider.conf.yml
│   └── continue/                     .continuerules
│
├── developer-handbook/           ← Human Developer Guides & Prompts
│   ├── README.md                     (Master Handbook index)
│   ├── getting-started/             (HOW_TO_USE.md, WORKING_WITH_AI.md)
│   ├── guidelines/                  (APPROVED_PLUGINS.md, DO_AND_DO_NOT.md, MODEL-ROUTING.md)
│   ├── prompts/                     (DAY_START_PROMPT.md, DAY_HANDOFF_PROMPT.md, GIT_PROMPTS.md, etc.)
│   └── reference/                   (PROJECT-CONTEXT-UNDERSTANDING.md, CREDIT-OPTIMIZATION.md, etc.)
├── bin/cli.js                    ← npx CLI setup wizard
├── package.json                  ← npm package manifest
├── QUICKSTART.md                 ← Fast onboarding guide
└── CHANGELOG.md                  ← Release history
```

---

## 🚀 Quickstart & Installation

See [QUICKSTART.md](QUICKSTART.md) for full instructions.

### Option 1: PowerShell (Windows — Recommended)
```powershell
irm https://raw.githubusercontent.com/oznerta/universal-ai-gateway-kit/main/install.ps1?v=1 | iex
```

### Option 2: Bash (macOS / Linux / Git Bash)
```bash
curl -fsSL https://raw.githubusercontent.com/oznerta/universal-ai-gateway-kit/main/install.sh | bash
```

---

## 🔄 Step-by-Step Usage Workflow

### 1. Project Intake (60 Seconds)
Open `.omnigate/PROJECT-CONTEXT.md` and verify basic details:
- Leave **Tech Stack** fields as `<AUTO_DETECT>`. Your AI assistant automatically inspects `package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, etc.
- Add active sprint tasks under Section 3.

### 2. Session Start Protocol
At the beginning of your pair programming session, send this primer prompt to your AI assistant:

```text
Please read OMNIGATE.md, .omnigate/rules/hard-stops.md, and .omnigate/rules/secret-handling.md.
Then read active Current Sprint Tasks in .omnigate/PROJECT-CONTEXT.md. Let's begin today's task!
```

### 3. Task-Gated Rule Execution
As you code, your AI assistant dynamically reads specific rules from `.omnigate/rules/` only when triggered by task gates:
- **Writing APIs** → Triggers `API` gate (`api-and-services.md`).
- **Database Schemas & ORM** → Triggers `DB` gate (`database-and-data.md`).
- **Building UI Screens** → Triggers `UI` gate (`skills/ui-ux-design/SKILL.md`).
- **Git Commits & PRs** → Triggers `GIT` gate (`git-and-workflow.md`).

### 4. Invoking Subagent Personas
When you need specialized reviews, prompt your AI assistant to assume a persona:
- *"Act as security-reviewer and audit our auth endpoints"* → Loads `.omnigate/agents/security-reviewer.md`.
- *"Act as database-architect to review our migration script"* → Loads `.omnigate/agents/database-architect.md`.

### 5. Session Handoff & Memory Persistence
When ending a session, use the handoff prompt from `developer-handbook/prompts/DAY_HANDOFF_PROMPT.md`:
> *"Summarize today's work. If database models or API structures changed, update the Mermaid diagrams in `.omnigate/PROJECT-CONTEXT.md`. If architectural decisions or gotchas were discovered, record them under Living Memory in `PROJECT-CONTEXT.md`."*

---

## 💰 Token Cost & Optimization Guide

OmniGate AI is designed to minimize LLM token spend across your engineering team:

1. **Progressive Disclosure**: By loading domain rules on demand instead of pre-loading everything upfront, you save 10,000 to 40,000 tokens on **every single request**.
2. **Model Tier Routing**:
   - **Tier 1 (Fast / Light)**: Use Haiku / Flash / Mini models for unit tests, docstrings, formatting, and basic CRUD.
   - **Tier 2 (Standard / Balanced)**: Use Sonnet / 4o / Pro models for general feature development and API integration.
   - **Tier 3 (High Reasoning)**: Reserve Opus / Reasoning models strictly for complex architecture design and hard debugging.
3. **Prompt Caching**: `OMNIGATE.md` and `.omnigate/rules/hard-stops.md` use stable, clean header formatting that automatically triggers provider-level prompt caching (Anthropic / OpenAI / Gemini), cutting repeat input token costs by up to **90%**.

---

## ❓ Frequently Asked Questions (FAQ)

### Q1: Does OmniGate AI require installing any npm or python packages into my application runtime?
**No.** OmniGate AI consists entirely of plain-text markdown rules, assistant adapters, and local project context. It never alters your production dependencies or build artifacts.

### Q2: How does stack auto-detection work?
When `.omnigate/PROJECT-CONTEXT.md` contains `<AUTO_DETECT>`, your AI coding assistant reads your workspace manifest files (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, `pom.xml`, etc.) at startup to automatically discover your language, web framework, database ORM, and test runners.

### Q3: How do I add custom rules for my team?
Simply create a new `.md` file inside `.omnigate/rules/` (for example: `custom-api-standards.md`) and add a gate row to the Task-Gated Loading Table in `OMNIGATE.md`.

### Q4: Can team members use different AI assistants on the same repo?
**Yes!** OmniGate AI includes pre-packaged adapters in `adapters/`. If one developer uses Antigravity (`AGENTS.md`) and another uses Claude Code (`CLAUDE.md`) or Cursor (`.cursorrules`), both assistants will bootstrap `OMNIGATE.md` and enforce identical governance rules.

### Q5: How do I enable the Git Pre-Commit Hook?
To block secret leaks and unverified commits automatically, run:
```bash
cp .omnigate/hooks/pre-commit .git/hooks/pre-commit
chmod +x .git/hooks/pre-commit
```

### Q6: How does OmniGate handle database migration safety?
`.omnigate/rules/database-and-data.md` strictly forbids AI assistants from executing destructive DDL (`DROP TABLE`, `TRUNCATE`) or running production migrations without explicit human review and forward/rollback migration scripts.

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
