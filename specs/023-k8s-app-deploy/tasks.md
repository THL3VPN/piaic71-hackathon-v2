# Tasks: Kubernetes Workload Deployments

**Input**: Design documents from `/specs/023-k8s-app-deploy/`
**Prerequisites**: plan.md (required), spec.md (required for user stories), research.md, data-model.md, contracts/

**Tests**: Not required (deployment manifests only; no runtime code changes).

**Organization**: Tasks are grouped by user story to enable independent implementation and verification.

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Define manifest structure and prerequisites

- [x] T001 [P] Create `k8s/` directory and manifest placeholders in `k8s/todo-mcp.yaml`, `k8s/todo-backend.yaml`, `k8s/todo-frontend.yaml`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Shared labels and namespace conventions

- [x] T002 Define common labels/selectors in all manifests in `k8s/todo-mcp.yaml`, `k8s/todo-backend.yaml`, `k8s/todo-frontend.yaml`

---

## Phase 3: User Story 1 - Deploy application components (Priority: P1) 🎯 MVP

**Goal**: Deploy three components with services

**Independent Test**: `kubectl get deployments/pods/services -n todo` shows Ready/Running and services.

### Implementation for User Story 1

- [x] T003 [US1] Add MCP Deployment + Service in `k8s/todo-mcp.yaml` (image `todo-mcp:dev`, port 9000, ClusterIP)
- [x] T004 [US1] Add Backend Deployment + Service in `k8s/todo-backend.yaml` (image `todo-backend:dev`, port 8000, ClusterIP)
- [x] T005 [US1] Add Frontend Deployment + Service in `k8s/todo-frontend.yaml` (image `todo-frontend:dev`, port 3000, ClusterIP)

---

## Phase 4: User Story 2 - Internal service communication (Priority: P2)

**Goal**: Ensure backend reaches MCP via service DNS

**Independent Test**: Backend environment uses MCP service URL and logs show successful connection.

### Implementation for User Story 2

- [x] T006 [US2] Set MCP service URL for backend in `k8s/todo-backend.yaml` (MCP_SERVER_URL=http://todo-mcp:9000)

---

## Phase 5: User Story 3 - Runtime configuration injection (Priority: P3)

**Goal**: Inject secrets/configmaps into pods

**Independent Test**: Pods start with required env vars; no CrashLoopBackOff.

### Implementation for User Story 3

- [x] T007 [US3] Inject `todo-secrets` into backend env in `k8s/todo-backend.yaml`
- [x] T008 [US3] Inject `todo-config` into backend env in `k8s/todo-backend.yaml`
- [x] T009 [US3] Inject `todo-config` into frontend env in `k8s/todo-frontend.yaml`

---

## Phase 6: Polish & Cross-Cutting Concerns

- [x] T010 Add readiness/liveness probes for backend and MCP in `k8s/todo-backend.yaml` and `k8s/todo-mcp.yaml`
- [x] T011 Update verification steps in `specs/023-k8s-app-deploy/quickstart.md` if needed
- [x] T012 Set MCP server bind address in `k8s/todo-mcp.yaml` (MCP_SERVER_URL=http://0.0.0.0:9000)
- [x] T013 Add combined manifest file in `k8s/all.yaml` and update `specs/023-k8s-app-deploy/quickstart.md`

---

## Dependencies & Execution Order

- Phase 1 → Phase 2 → User stories in priority order (P1 → P2 → P3) → Polish.
- T006 depends on T003 (MCP service defined).
- T007–T009 depend on T004/T005 manifest structure.

## Parallel Opportunities

- T003, T004, T005 can be done in parallel after T001/T002.
- T007–T009 can be done in parallel after T004/T005.
