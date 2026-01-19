# Tasks: Ingress Routing

**Input**: Design documents from `/specs/025-ingress-routing/`
**Prerequisites**: plan.md, spec.md, research.md, contracts/ingress-routing.md, quickstart.md

**Tests**: Not required for this step (manifest/config only); validation uses kubectl and curl per quickstart.

**Organization**: Tasks are grouped by user story to enable independent implementation and verification.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2)
- Include exact file paths in descriptions

## Phase 1: Setup (Shared Infrastructure)

- [x] T001 Confirm ingress-nginx addon enabled in Minikube (document in /home/aie/all_data/piaic71-hackathon-v2/specs/025-ingress-routing/quickstart.md)

---

## Phase 2: Foundational (Blocking Prerequisites)

- [x] T002 Confirm namespace `todo` and services `todo-frontend` and `todo-backend` exist (document checks in /home/aie/all_data/piaic71-hackathon-v2/specs/025-ingress-routing/quickstart.md)

**Checkpoint**: Foundation ready - user story work can begin

---

## Phase 3: User Story 1 - Single Host Access (Priority: P1) 🎯 MVP

**Goal**: Provide a single host entry to reach the app frontend and backend.

**Independent Test**: Browser loads `http://todo.local/` after host mapping; backend responds via `http://todo.local/api/*`.

- [x] T003 [US1] Add ingress manifest for host routing in `k8s/todo-ingress.yaml`
- [x] T004 [US1] Document host mapping and verification steps in `/home/aie/all_data/piaic71-hackathon-v2/specs/025-ingress-routing/quickstart.md`

**Checkpoint**: User Story 1 routing works and is documented

---

## Phase 4: User Story 2 - Predictable Routing (Priority: P2)

**Goal**: Ensure prefix-based routing sends `/` to frontend and `/api/*` to backend.

**Independent Test**: `curl http://todo.local/` serves frontend; `curl http://todo.local/api/health` reaches backend.

- [x] T005 [US2] Verify prefix routing rules match contract and update `/home/aie/all_data/piaic71-hackathon-v2/specs/025-ingress-routing/contracts/ingress-routing.md` if needed
- [x] T006 [US2] Add troubleshooting notes for 404 and no-address cases in `/home/aie/all_data/piaic71-hackathon-v2/specs/025-ingress-routing/quickstart.md`

**Checkpoint**: User Story 2 routing behavior and troubleshooting steps are documented

---

## Phase 5: Polish & Cross-Cutting Concerns

- [x] T007 [P] Ensure MCP is not exposed in ingress manifest (`k8s/todo-ingress.yaml`)
- [x] T008 [P] Run quickstart validation and record any deltas in `/home/aie/all_data/piaic71-hackathon-v2/specs/025-ingress-routing/quickstart.md`

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies
- **Foundational (Phase 2)**: Depends on Setup completion
- **User Stories (Phase 3+)**: Depend on Foundational completion
- **Polish (Phase 5)**: Depends on User Stories completion

### User Story Dependencies

- **User Story 1 (P1)**: Starts after Phase 2
- **User Story 2 (P2)**: Starts after Phase 2

### Parallel Opportunities

- T007 and T008 can run in parallel after user story phases

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 and Phase 2
2. Complete User Story 1 tasks
3. Validate with quickstart

### Incremental Delivery

1. Complete User Story 1
2. Complete User Story 2
3. Polish and validation
