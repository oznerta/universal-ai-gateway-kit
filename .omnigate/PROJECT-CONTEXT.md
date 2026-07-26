# Project Context & Living Blueprint

> **Single Source of Truth** for project identity, tech stack, phased roadmap, system architecture, database schema, and living project memory.

---

## 1. Basic Project Identity & Commands

- **Project Name**: `<PROJECT_NAME>`
- **Description**: `<SHORT_DESCRIPTION>`
- **Repository URL**: `<REPO_URL>`
- **Primary Tech Stack**: `<AUTO_DETECT>` (e.g. TypeScript, Node.js, React, PostgreSQL)
- **Validation Commands**:
  - **Build**: `<AUTO_DETECT>` (e.g. `npm run build` / `cargo build` / `go build`)
  - **Unit Tests**: `<AUTO_DETECT>` (e.g. `npm test` / `pytest` / `go test ./...`)
  - **Linter**: `<AUTO_DETECT>` (e.g. `npm run lint` / `flake8` / `golangci-lint`)

---

## 2. Phased Implementation Roadmap & Active Sprint

```mermaid
gantt
    title Implementation Phase Roadmap
    dateFormat YYYY-MM-DD
    section Phase 1: MVP Setup
    Auth & DB Setup :p1, 2026-08-01, 7d
```

- [ ] **Phase 1: MVP Foundation & Database Setup**
- [ ] **Phase 2: Core Domain Logic & API Endpoints**
- [ ] **Phase 3: Frontend UI Components & State Binding**
- [ ] **Phase 4: Testing, Observability & Production Release**

---

## 3. System Architecture Diagram

```mermaid
graph TD
    Client[Client Browser / Mobile] --> API[Backend API Service]
    API --> Auth[Authentication Provider]
    API --> DB[(Database Store)]
```

---

## 4. Database Schema & Entity Relationships (ERD)

```mermaid
erDiagram
    USERS ||--o{ SESSIONS : has
    USERS {
        uuid id PK
        string email UK
        string password_hash
        datetime created_at
    }
    SESSIONS {
        uuid id PK
        uuid user_id FK
        string token UK
    }
```

---

## 5. Living Memory (ADRs & Project Gotchas)

### Architectural Decision Records (ADR)
- **[ADR-001] Initial Setup**: Record tech stack choices, ORM selection, and architectural trade-offs here.

### Gotchas & Lessons Learned
- **[Gotcha] Example**: Record environment quirks or library edge cases discovered during coding.
