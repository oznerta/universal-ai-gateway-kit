# Project Context

Durable, non-secret project facts. AI agents read this before making changes. Leave unknown fields as `<ASK_DEVELOPER>`; never guess.

Never store secrets here. Use placeholders such as `<HOSTING_RESOURCE>`, `<DATABASE_NAME>`, `<DATABASE_USER>`, and `<MCP_ALIAS>`.

---

## 1. Required Intake Status

- **Solution Cluster**: `<ASK_DEVELOPER>` (e.g. Agentic CRM, E-Commerce Platform)
- **Module**: `<ASK_DEVELOPER>` (e.g. Leads Generator, Inventory Management)
- **Business purpose**: `<ASK_DEVELOPER>`
- **Primary users**: `<ASK_DEVELOPER>` (e.g. Sales Team, Operations Staff, End Consumers)
- **Application type**: `<ASK_DEVELOPER>` (e.g. SPA, Server-Rendered, CLI, API-Only, Agentic)

---

## 2. Tech Stack & Dependencies

- **Backend stack and version**: `<AUTO_DETECT>` (e.g. PHP 8.5 / Laravel 13, Node 22 / Express, Python 3.12 / FastAPI)
- **Frontend stack and version**: `<AUTO_DETECT>` (e.g. React 19 + TypeScript, Vue 3, SvelteKit)
- **Database engine and version**: `<ASK_DEVELOPER>` (e.g. Azure SQL, PostgreSQL 16, MongoDB 7)
- **Package manager / runtime versions**: `<AUTO_DETECT>` (e.g. Composer + NPM, pnpm, Poetry)
- **Authentication model**: `<ASK_DEVELOPER>` (e.g. JWT, OAuth2, SSO via Entra ID, Session-Based)
- **Data sensitivity / PII**: `<ASK_DEVELOPER>` (None / Low / Medium / High)

### Validation Commands

- **Build**: `<AUTO_DETECT>` (e.g. `npm run build` / `cargo build` / `go build`)
- **Unit Tests**: `<AUTO_DETECT>` (e.g. `npm test` / `pytest` / `php artisan test`)
- **Linter**: `<AUTO_DETECT>` (e.g. `npm run lint` / `flake8` / `vendor/bin/pint`)

### Stack & Library Decisions

- **Framework choice rationale**: `<ASK_DEVELOPER>`
- **Approved libraries**: `<ASK_DEVELOPER>` (e.g. Lucide React for icons, Zod for validation)
- **Banned / disallowed libraries**: `<ASK_DEVELOPER>`
- **Formatter / linter config**: `<AUTO_DETECT>` (e.g. `/eslint.config.js`, `pyproject.toml`)
- **Lockfile policy**: `<AUTO_DETECT>` (e.g. `package-lock.json`, `composer.lock`)
- **Data-access layer / pattern**: `<ASK_DEVELOPER>` (e.g. Eloquent ORM, Prisma, raw SQL)

---

## 3. Current Sprint Tasks

### Sprint: `<SPRINT_NAME>`

#### Module: `<MODULE_NAME>`

##### Feature: `<FEATURE_NAME>`

- [ ] `<TASK_DESCRIPTION>`
  - Validation commands: `<VALIDATION_STEPS>`
  - Success criteria: `<CRITERIA>`

---

## 4. Scope & Non-Goals

- **Declared non-goals / out-of-scope**: `<ASK_DEVELOPER>`
- **Deferred work pushed to a later phase**: `<ASK_DEVELOPER>`

---

## 5. System Boundaries

- **What the system does**: `<ASK_DEVELOPER>`
- **What the system does NOT do**: `<ASK_DEVELOPER>`
- **External integration seams**: `<ASK_DEVELOPER>` (e.g. Apollo, Stripe, SendGrid)
- **Module / layer map**: `<ASK_DEVELOPER>` (describe folder structure and dependency direction)
- **Allowed dependency direction**: `<ASK_DEVELOPER>` (e.g. Frontend → API over HTTP only; no cross-imports)

---

## 6. System Architecture Diagram

```mermaid
graph TD
    Client["Client Browser / Mobile"] --> API["Backend API Service"]
    API --> Auth["Authentication Provider"]
    API --> DB[("Database Store")]
```

---

## 7. Database Schema & Entity Relationships (ERD)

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

## 8. Phased Implementation Roadmap & Active Sprint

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

## 9. UI Application Definition

### App Identity

- **App name**: `<ASK_DEVELOPER>`
- **Browser / document title-bar name**: `<ASK_DEVELOPER>`
- **Tagline**: `<ASK_DEVELOPER>`
- **Brand-assets destination path**: `<ASK_DEVELOPER>` (e.g. `src/assets/`)

### Approved Design Values

- **Company name**: `<ASK_DEVELOPER>`
- **Company logos per theme**: `<ASK_DEVELOPER>` (light/dark expanded + collapsed)
- **Favicon per theme**: `<ASK_DEVELOPER>` (light/dark)
- **Design tokens / palette**: `<ASK_DEVELOPER>` (brand colors, surfaces, token file path)
- **Fonts**: `<ASK_DEVELOPER>` (e.g. Montserrat headings + Source Sans 3 body)
- **Density**: `<ASK_DEVELOPER>` (compact / comfortable / spacious)
- **Icon style**: `<ASK_DEVELOPER>` (e.g. Lucide 24px outline, Material Filled)
- **Accessibility target**: `<ASK_DEVELOPER>` (e.g. WCAG AA, WCAG AAA)
- **Theme switcher**: `<ASK_DEVELOPER>` (System / Dark / Light, persistence location)

### UI Stack

- **UI framework**: `<AUTO_DETECT>` (e.g. React 19, Vue 3, Svelte)
- **Charting library**: `<ASK_DEVELOPER>` (e.g. Recharts, Chart.js, D3)
- **UI layout convention**: `<ASK_DEVELOPER>` (e.g. no-scroll viewport-locked, standard scroll)

### Feature Toggles (Defaults)

- **Customizable dashboard**: `<ASK_DEVELOPER>` (On / Off)
- **Notifications**: `<ASK_DEVELOPER>` (On / Off — in-app, email, push)
- **SSO / external IdP**: `<ASK_DEVELOPER>` (On / Off — provider)
- **Recycle bin (soft-delete + restore)**: `<ASK_DEVELOPER>` (On / Off)
- **Audit log**: `<ASK_DEVELOPER>` (On / Off)

---

## 10. Navigation Tree (Config-Driven, Sidebar)

> Define your app's full navigation structure here. This drives the sidebar, route generation, and access policies.
>
> **Format**: `Name [type] \`IconName\` → /route — Description`
>
> Types: `[leaf]` = clickable page, `[accordion]` = expandable group, `[action leaf]` = non-route action (e.g. deep-link)

- **`<CLUSTER_1>`** (e.g. Workspace):
  - Dashboard `[leaf]` `LayoutDashboard` → /dashboard — Main overview KPIs
  - `<GROUP_1>` `[accordion]` `<ICON>`
    - `<PAGE_1>` `[leaf]` `<ICON>` → `<ROUTE>` — `<DESCRIPTION>`
    - `<PAGE_2>` `[leaf]` `<ICON>` → `<ROUTE>` — `<DESCRIPTION>`
  - `<GROUP_2>` `[accordion]` `<ICON>`
    - `<PAGE_3>` `[leaf]` `<ICON>` → `<ROUTE>`
    - `<NESTED_GROUP>` `[accordion, nested]` `<ICON>`
      - `<PAGE_4>` `[leaf]` `<ICON>` → `<ROUTE>`
- **`<CLUSTER_2>`** (e.g. Compliance):
  - Audit Log `[leaf]` `Shield` → /compliance/audit
- **`<CLUSTER_3>`** (e.g. Administration):
  - Configuration `[accordion]` `Settings`
    - Overview `[leaf]` `SlidersHorizontal` → /admin/configuration
    - `<SETTINGS_PAGE>` `[leaf]` `<ICON>` → `<ROUTE>`

### Access Policies (per cluster)

| Cluster | Roles Granted |
| --- | --- |
| `<CLUSTER_1>` | `<ROLES>` (e.g. Viewer, Contributor, Collaborator, Admin) |
| `<CLUSTER_2>` | `<ROLES>` |
| `<CLUSTER_3>` | `<ROLES>` (e.g. Admin only) |

---

## 11. Entities

> List all domain entities the app manages. Include database table, screens, ownership, and state machine if applicable.

| Entity | Plural | DB Table | Screens | Owned? | State Machine |
| --- | --- | --- | --- | --- | --- |
| `<ENTITY_1>` | `<PLURAL>` | `<SCHEMA.TABLE>` | List, Detail, Create, Edit | Yes / No | `<STATE_1>` → `<STATE_2>` → `<STATE_3>` |
| `<ENTITY_2>` | `<PLURAL>` | `<SCHEMA.TABLE>` | List, Detail | No | None |

---

## 12. Roles & Tenancy

| Role | Tier | Record Scope |
| --- | --- | --- |
| Administrator | admin | ALL records; only role that permanently deletes |
| Collaborator | team | OWN + Business Unit records |
| Contributor | self | OWN or directly assigned records only |
| Viewer | read-only | Read-only; scope per app |

- **Tenancy**: `<ASK_DEVELOPER>` (single-tenant / multi-tenant)
- **Team / org hierarchy**: `<ASK_DEVELOPER>` (e.g. Admin → Business Unit → Team)

---

## 13. Security & Identity Conventions

- **Auth mechanism**: `<ASK_DEVELOPER>` (e.g. ECC SSO, Auth0, Firebase Auth, Sanctum)
- **Secret manager / store**: `<ASK_DEVELOPER>` (e.g. Azure Key Vault, AWS Secrets Manager)
- **CI credential model**: `<ASK_DEVELOPER>` (e.g. OIDC federation, static secrets)
- **Token signing scheme**: `<ASK_DEVELOPER>` (e.g. opaque app token, RS256 JWT)
- **Authorization scope convention**: `<ASK_DEVELOPER>` (e.g. RBAC with gates/policies)
- **Password hashing algorithm**: `<ASK_DEVELOPER>` (e.g. bcrypt, Argon2id)
- **Token / session lifetime policy**: `<ASK_DEVELOPER>`
- **Encryption in transit**: `<ASK_DEVELOPER>` (e.g. HTTPS only, TLS 1.2+)
- **Encryption at rest**: `<ASK_DEVELOPER>` (e.g. Azure TDE, AES-256)
- **Key rotation schedule**: `<ASK_DEVELOPER>`
- **Field-level encryption targets**: `<ASK_DEVELOPER>` (columns with PII/secrets)

---

## 14. Deployment Policy

- **Deployment target**: `<ASK_DEVELOPER>` (e.g. Azure, AWS, Vercel, Railway)
- **Deployment method**: `<ASK_DEVELOPER>` (e.g. GitHub Actions, GitLab CI, manual)
- **Source control provider**: `<ASK_DEVELOPER>` (e.g. GitHub, GitLab, Bitbucket)
- **Repository URL**: `<REPO_URL>`
- **CI/CD pipeline**: `<ASK_DEVELOPER>` (describe workflow files and triggers)
- **Hosting platform**: `<ASK_DEVELOPER>` (e.g. Azure App Service + Static Web Apps)
- **Runtime / build model**: `<ASK_DEVELOPER>` (e.g. Node + Vite build → static deploy)
- **Local dev support**: `<AUTO_DETECT>` (e.g. `npm run dev`, `docker compose up`)
- **Environment URLs**:
  - `DEV`: `<URL>`
  - `QA`: `<URL>`
  - `STAGING`: `<URL>`
  - `PROD`: `<URL>`
- **Production deployment action**: AI agents must NOT deploy, migrate, or publish to production without explicit developer approval.

---

## 15. API / Interface Conventions

> Only if the project exposes or consumes a service interface.

- **Interface paradigm**: `<ASK_DEVELOPER>` (e.g. REST JSON, GraphQL, gRPC, tRPC)
- **Resource naming style**: `<ASK_DEVELOPER>` (e.g. plural nouns + HTTP verbs)
- **Error contract format**: `<ASK_DEVELOPER>` (e.g. `{ error: { code, message, details } }`)
- **Version scheme**: `<ASK_DEVELOPER>` (e.g. URI `/api/v1`, header-based)
- **Pagination style**: `<ASK_DEVELOPER>` (e.g. page/per_page with max 25, cursor-based)
- **Standard headers**: `<ASK_DEVELOPER>` (e.g. `Authorization`, `X-Correlation-Id`, `Idempotency-Key`)
- **API spec tool & location**: `<ASK_DEVELOPER>` (e.g. OpenAPI 3.1 at `docs/openapi.yaml`)

---

## 16. Quality, Observability & Operability

- **Minimum test coverage bar**: `<ASK_DEVELOPER>` (e.g. 80%)
- **Feature flag mechanism**: `<ASK_DEVELOPER>` (e.g. `config/features.php` with `FEATURE_*` env vars)
- **Structured logging format**: `<ASK_DEVELOPER>` (e.g. JSON with correlationId, level, timestamp)
- **Metrics / tracing destination**: `<ASK_DEVELOPER>` (e.g. Azure Monitor, Datadog, Prometheus)
- **Health / readiness endpoint**: `<AUTO_DETECT>` (e.g. `GET /up`, `GET /health`)

---

## 17. Resilience Thresholds

- **Outbound call timeouts**: `<ASK_DEVELOPER>` (per dependency — e.g. connect 10s, request 30s)
- **Retry policy**: `<ASK_DEVELOPER>` (e.g. 3 attempts, exponential backoff with jitter)
- **Circuit-breaker thresholds**: `<ASK_DEVELOPER>` (trip / reset thresholds)
- **Dead-letter / replay**: `<ASK_DEVELOPER>` (e.g. `failed_jobs` table with `queue:retry`)
- **Idempotency strategy**: `<ASK_DEVELOPER>` (e.g. `Idempotency-Key` header)

---

## 18. Data Lifecycle Governance

- **Data sensitivity classification**: `<ASK_DEVELOPER>` (e.g. Public / Internal / Confidential / Restricted)
- **Retention period per class**: `<ASK_DEVELOPER>` (e.g. 7 years default)
- **Audit log retention**: `<ASK_DEVELOPER>`
- **Privacy regime**: `<ASK_DEVELOPER>` (e.g. GDPR, CCPA, PDPA, None)
- **Backup retention window**: `<ASK_DEVELOPER>`
- **RPO / RTO per environment**: `<ASK_DEVELOPER>`

---

## 19. Configuration Contract

- **Config example file**: `<AUTO_DETECT>` (e.g. `.env.example`)
- **Config loader**: `<AUTO_DETECT>` (e.g. dotenv, Laravel config, Vite `import.meta.env`)
- **Config precedence**: `<ASK_DEVELOPER>` (e.g. process env → `.env` → config defaults)
- **Required env keys** (names only, never values): `<ASK_DEVELOPER>`

---

## 20. Git & Review Knobs

- **Commit signing policy**: `<ASK_DEVELOPER>` (required / not required)
- **Merge strategy**: `<ASK_DEVELOPER>` (squash / rebase / merge commit)
- **Required approver count**: `<ASK_DEVELOPER>` (e.g. 1 superior approval)
- **Branch naming convention**: `<ASK_DEVELOPER>` (e.g. `feature/`, `fix/`, `chore/`)

---

## 21. Living Memory (ADRs & Gotchas)

### Architectural Decision Records (ADR)

- **[ADR-001] Initial Setup**: Record tech stack choices, ORM selection, and trade-offs here.

### Gotchas & Lessons Learned

- **[Gotcha] Example**: Record environment quirks or library edge cases discovered during development.
