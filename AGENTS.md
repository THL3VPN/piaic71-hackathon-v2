```markdown
# AGENTS.md
Here is a **significantly improved, clearer, more actionable, more valuable** version of your **AGENTS.md**.
I kept the spirit but made it *practical*, *strict*, and *agent-compatible*, so Codex/Claude/Gemini/Copilot can actually follow it in real workflows.

---

# **AGENTS.md**

## **Purpose**

This project uses **Spec-Driven Development (SDD)** — a workflow where **no agent is allowed to write code until the specification is complete and approved**.
All AI agents (Codex, Claude, Copilot, Gemini, local LLMs, etc.) must follow the **Spec-Kit lifecycle**:

> **Specify → Plan → Tasks → Implement**

This prevents “vibe coding,” ensures alignment across agents, and guarantees that every implementation step maps back to an explicit requirement.

---

## **How Agents Must Work**

Every agent in this project MUST obey these rules:

1. **Never generate code without a referenced Task ID.**
2. **Never modify architecture without updating `speckit.plan`.**
3. **Never propose features without updating `speckit.specify` (WHAT).**
4. **Never change approach without updating `speckit.constitution` (Principles).**
5. **Every code file must contain a comment linking it to the Task and Spec sections.**

If an agent cannot find the required spec, it must **stop and request it**, not improvise.

---

## **Spec-Kit Workflow (Source of Truth)**

### **1. Constitution (WHY — Principles & Constraints)**

File: `speckit.constitution`
Defines the project’s non-negotiables: architecture values, security rules, tech stack constraints, performance expectations, and patterns allowed.

Agents must check this before proposing solutions.

---

### **2. Specify (WHAT — Requirements, Journeys & Acceptance Criteria)**

File: `speckit.specify`

Contains:

* User journeys
* Requirements
* Acceptance criteria
* Domain rules
* Business constraints

Agents must not infer missing requirements — they must request clarification or propose specification updates.

---

### **3. Plan (HOW — Architecture, Components, Interfaces)**

File: `speckit.plan`

Includes:

* Component breakdown
* APIs & schema diagrams
* Service boundaries
* System responsibilities
* High-level sequencing

All architectural output MUST be generated from the Specify file.

---

### **4. Tasks (BREAKDOWN — Atomic, Testable Work Units)**

File: `speckit.tasks`

Each Task must contain:

* Task ID
* Clear description
* Preconditions
* Expected outputs
* Artifacts to modify
* Links back to Specify + Plan sections

Agents **implement only what these tasks define**.

---

### **5. Implement (CODE — Write Only What the Tasks Authorize)**

Agents now write code, but must:

* Reference Task IDs
* Follow the Plan exactly
* Not invent new features or flows
* Stop and request clarification if anything is underspecified

> The golden rule: **No task = No code.**

---

## **Agent Behavior in This Project**

### **When generating code:**

Agents must reference:

```
[Task]: T-001
[From]: speckit.specify §2.1, speckit.plan §3.4
```

### **When proposing architecture:**

Agents must reference:

```
Update required in speckit.plan → add component X
```

### **When proposing new behavior or a new feature:**

Agents must reference:

```
Requires update in speckit.specify (WHAT)
```

### **When changing principles:**

Agents must reference:

```
Modify constitution.md → Principle #X
```

---

## **Agent Failure Modes (What Agents MUST Avoid)**

Agents are NOT allowed to:

* Freestyle code or architecture
* Generate missing requirements
* Create tasks on their own
* Alter stack choices without justification
* Add endpoints, fields, or flows that aren’t in the spec
* Ignore acceptance criteria
* Produce “creative” implementations that violate the plan

If a conflict arises between spec files, the **Constitution > Specify > Plan > Tasks** hierarchy applies.

---

## **Developer–Agent Alignment**

Humans and agents collaborate, but the **spec is the single source of truth**.
Before every session, agents should re-read:

1. `.memory/constitution.md`

This ensures predictable, deterministic development.
```

## Active Technologies
- Python 3.12+ (required) + UV-managed Python packages: typer (entry wrapper), questionary (interactive menus), rich (tables/messages), pytest (tests) (001-interactive-todo-cli)
- In-memory only (no filesystem, no DB) (001-interactive-todo-cli)
- Python 3.13+ (constitution requires 3.12+, using 3.13) + FastAPI, uvicorn, pytest (with pytest-cov) (001-fastapi-health)
- N/A (no database) (001-fastapi-health)
- Python 3.13 (constitution requires 3.12+, using 3.13) + UV-managed: fastapi, sqlmodel, uvicorn, httpx (tests), pytest/pytest-cov; database driver via SQLModel (psycopg recommended) (003-sqlmodel-neon-tasks)
- Neon Serverless PostgreSQL via `DATABASE_URL` env var (003-sqlmodel-neon-tasks)
- Python 3.13 (UV-managed interpreter) with strict type hints. + `fastapi`, `uvicorn`, `sqlmodel`, `psycopg`, `questionary`/`rich` remain in place per constitution; new routes will rely on existing service modules. (004-backend-tasks-external-apis)
- Neon Serverless PostgreSQL (configured via `DATABASE_URL` and shared engine/session helpers). (004-backend-tasks-external-apis)
- Frontend — JavaScript/TypeScript (Next.js 16+); Backend already running on Python 3.13 via UV + `next`, `react`, `node` (frontend); existing UV-managed backend packages remain untouched (001-frontend-health)
- Backend health endpoint (stateless JSON), no new storage required (001-frontend-health)
- Backend UV-managed Python 3.12+, Frontend Next.js 18.3 (App Router) with TypeScript + backend already uses UV + pytest; frontend will use Next.js + Vitest/Testing Library + ESLint flat config (005-linking-api-to-frontends)
- PostgreSQL (Neon) provided by backend service, accessible via existing SQLModel task API (005-linking-api-to-frontends)
- Python 3.12+ (required) + UV-managed Python packages [list specifics] (006-jwt-auth)
- Python 3.13 (per repo) with type hints everywhere. + FastAPI, SQLModel + psycopg (Neon), passlib[bcrypt] for password hashing, jose/pyjwt for JWT, anyio/pytest for async tests. (001-user-pass-tasks)
- Neon PostgreSQL via `DATABASE_URL`; tasks and users in SQLModel. (001-user-pass-tasks)
- Python 3.13 (meets Python 3.12+ requirement) + FastAPI, SQLModel, SQLAlchemy (async), psycopg, uvicorn, pytest, pytest-cov, httpx (008-chat-storage)
- Neon PostgreSQL via `DATABASE_URL` (async engine) (008-chat-storage)
- Python 3.12+ (repo uses 3.13) + fastapi, sqlmodel, psycopg, uvicorn, pytest, pytest-cov, httpx (009-message-history-read)
- Neon Serverless PostgreSQL (via `DATABASE_URL`) (009-message-history-read)
- Python 3.12+ (repo uses 3.13) + fastapi, uvicorn, sqlmodel, psycopg, openai (Agents SDK), pytest (013-agent-tool-calls)
- PostgreSQL (Neon via `DATABASE_URL`) (013-agent-tool-calls)
- Python 3.12+ (repo uses 3.13) + fastapi, uvicorn, sqlmodel, psycopg, openai (Agents SDK), pytest, official MCP SDK (015-mcp-server-extraction)
- Python 3.12+ (required) + UV-managed Python packages [list specifics] (016-chat-ui-integration)
- TypeScript 5.3 + React 18.3 (Next.js App Router) + next (App Router), react, OpenAI ChatKit, testing-library, vitest (016-chat-ui-integration)
- Browser local storage for `active_conversation_id`; backend remains source of truth for chat history (016-chat-ui-integration)
- TypeScript 5.3 + React 18.3 (Next.js App Router) + Next.js, React, Testing Library, Vitest (017-add-chat-widget)
- Browser storage for conversation identifier (017-add-chat-widget)
- TypeScript 5.3 (Next.js App Router) + React 18.3, Next.js (canary), Vitest, Testing Library; add Tailwind CSS for styling utilities (018-chat-widget-polish)
- Browser localStorage (conversation id); backend remains source of truth (018-chat-widget-polish)
- Shell commands (no runtime code changes; Python 3.12+ baseline remains unchanged) + Minikube, kubectl, Docker (installed locally) (020-minikube-bootstrap)
- Bash/CLI documentation (no runtime code changes) + Minikube, kubectl, Docker CLI (020-minikube-bootstrap)
- Python 3.12+ (required; no new runtime code expected) + kubectl, Minikube (local cluster) (022-k8s-config-secrets)
- Kubernetes Secret + ConfigMap (022-k8s-config-secrets)
- Python 3.12+ (no runtime code changes expected) + kubectl, Minikube, Kubernetes manifests (023-k8s-app-deploy)
- Kubernetes Secrets + ConfigMaps (023-k8s-app-deploy)
- YAML manifests (Kubernetes); Python 3.12+ remains for runtime services (unchanged) + Kubernetes, ingress-nginx addon in Minikube (001-ingress-routing)
- N/A (ingress only) (001-ingress-routing)

## Recent Changes
- 001-interactive-todo-cli: Added Python 3.12+ (required) + UV-managed Python packages: typer (entry wrapper), questionary (interactive menus), rich (tables/messages), pytest (tests)
