# OmniGate AI — Quickstart Guide

Get **OmniGate AI** running in any project in under 10 seconds.

---

## ⚡ 1. The Super-Fast One-Liners

Choose your preferred way to install OmniGate directly into your project:

### Option A: `npx github:...` (Easiest for Node/JS/TS projects — No install needed)

Open your project terminal and run:

```bash
npx github:oznerta/universal-ai-gateway-kit --assistant antigravity
```

> **Supported Assistant Values**: `antigravity`, `claude`, `cursor`, `windsurf`, `copilot`, `codex`, `aider`, `continue`.

---

### Option B: PowerShell One-Liner (Windows Native)

```powershell
Invoke-RestMethod -Uri "https://raw.githubusercontent.com/oznerta/universal-ai-gateway-kit/main/install.ps1" -OutFile "$env:TEMP\install.ps1"; & "$env:TEMP\install.ps1" -TargetDir "." -Assistant antigravity
```

---

### Option C: Bash One-Liner (macOS / Linux / Git Bash)

```bash
curl -fsSL https://raw.githubusercontent.com/oznerta/universal-ai-gateway-kit/main/install.sh | bash -s -- . --assistant antigravity
```

---

## 📁 2. What Gets Installed Into Your Project

Only 3 clean items are added to your project root:

```text
your-project/
├── OMNIGATE.md                  # Master Authoritative Loader (v1.0.0)
├── AGENTS.md                    # Adapter for your AI assistant (e.g. Antigravity)
└── .omnigate/                   # Rules & Subagent Personas
    ├── PROJECT-CONTEXT.md       # Project setup & active tasks
    ├── rules/                   # 12 Task-gated governance rules
    └── agents/                  # 6 Subagent personas
```

---

## ⚙️ 3. Intake Setup (60 Seconds)

Open `.omnigate/PROJECT-CONTEXT.md` in your project and update:

```markdown
## 1. Basic Project Identity
- Project Name: My Project
- Description: Fast API backend with React frontend

## 4. Current Sprint / Active Tasks
- [ ] Task 1: Setup database models and user authentication
```

> **Tech Stack Auto-Discovery**: You can leave `Tech Stack` fields as `<AUTO_DETECT>`. Your AI assistant will automatically inspect your manifest file (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, etc.).

---

## 💬 4. Daily Session Start Prompt

Send this primer prompt at the start of your AI pair programming session:

```text
Please read OMNIGATE.md, .omnigate/rules/hard-stops.md, and .omnigate/rules/secret-handling.md.
Then read active Current Sprint Tasks in .omnigate/PROJECT-CONTEXT.md. Let's begin today's task!
```
