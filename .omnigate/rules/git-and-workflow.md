# Git & Workflow Rules

Applies whenever working with branches, commits, Pull Requests, version tags, or deployment pipelines.

## 1. Git & Source Control Guidance

- **Branching Model**: Standard branch hierarchy: `main`/`master` (production), `dev` (integration), `feature/*` (features), `bugfix/*` (fixes).
- **Commit Messages**: Use Conventional Commits formatting (`feat: ...`, `fix: ...`, `refactor: ...`, `docs: ...`, `test: ...`).
- **Targeted Staging**: Stage files deliberately. Never commit `.env` files, build output, or secret keys.

## 2. Pull Requests & PR Hand-Off

- **PR Descriptions**: Summarize what changed, why, validation commands executed, and any breaking changes or database impacts.
- **Developer Hand-Off**: Provide the PR comparison URL and allow the developer to review and merge unless explicitly instructed to automate the merge.

## 3. Version Tagging & Deployment Approval

- **Version Tags**: Use semantic versioning (`v1.0.0`) or calendar versioning (`v2026.1.0`).
- **Deployment Confirmation**: Source control actions (commit, push, branch, PR) are standard development operations, but executing live production deployments or migrations strictly requires explicit developer approval.
