# Tasks: Minikube Bootstrap

**Input**: Design documents from `specs/020-minikube-bootstrap/`
**Prerequisites**: plan.md (required), spec.md (required), research.md, data-model.md, contracts/, quickstart.md

**Tests**: No automated tests required (documentation-only feature); manual verification steps captured in `specs/020-minikube-bootstrap/quickstart.md`.

**Organization**: Tasks are grouped by user story to enable independent completion and validation.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2, US3)
- Include exact file paths in descriptions

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Documentation scaffolding for the feature

- [X] T001 Create initial quickstart shell for bootstrap steps in `specs/020-minikube-bootstrap/quickstart.md`
- [X] T002 Capture research decisions in `specs/020-minikube-bootstrap/research.md`
- [X] T003 Record “no entities” in `specs/020-minikube-bootstrap/data-model.md`
- [X] T004 Note no API contracts in `specs/020-minikube-bootstrap/contracts/README.md`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Baseline prerequisites and verification steps

- [X] T005 Document prerequisites (minikube/kubectl/docker) in `specs/020-minikube-bootstrap/quickstart.md`
- [X] T006 Document verification commands (nodes/ingress/namespace) in `specs/020-minikube-bootstrap/quickstart.md`

**Checkpoint**: Quickstart has prerequisites + verification steps

---

## Phase 3: User Story 1 - Local cluster bootstrap (Priority: P1) 🎯 MVP

**Goal**: Start Minikube and enable ingress with rerunnable commands.

**Independent Test**: Follow quickstart and confirm cluster + ingress pods are ready.

- [X] T007 [US1] Add `minikube start` step in `specs/020-minikube-bootstrap/quickstart.md`
- [X] T008 [US1] Add `minikube addons enable ingress` step in `specs/020-minikube-bootstrap/quickstart.md`
- [X] T009 [US1] Add rerun-safe guidance for ingress enablement in `specs/020-minikube-bootstrap/quickstart.md`

**Checkpoint**: US1 steps and validation documented

---

## Phase 4: User Story 2 - Application namespace ready (Priority: P2)

**Goal**: Provide a dedicated namespace with rerunnable creation.

**Independent Test**: `kubectl get namespace app` shows namespace exists after steps.

- [X] T010 [US2] Add namespace creation step (`kubectl create namespace app || true`) in `specs/020-minikube-bootstrap/quickstart.md`
- [X] T011 [US2] Add rerun-safe guidance for namespace creation in `specs/020-minikube-bootstrap/quickstart.md`

**Checkpoint**: US2 steps documented and safe to rerun

---

## Phase 5: User Story 3 - Local image build targeting (Priority: P3)

**Goal**: Configure Docker to build inside Minikube runtime.

**Independent Test**: `docker ps` works after `eval "$(minikube docker-env)"`.

- [X] T012 [US3] Add Docker env switch step in `specs/020-minikube-bootstrap/quickstart.md`
- [X] T013 [US3] Add note about Docker running requirement in `specs/020-minikube-bootstrap/quickstart.md`

**Checkpoint**: US3 steps documented and validated

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Final consistency pass and readiness notes

- [X] T014 Normalize wording and ordering across `specs/020-minikube-bootstrap/quickstart.md`
- [X] T015 Ensure success criteria mapping is reflected in `specs/020-minikube-bootstrap/quickstart.md`

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies
- **Foundational (Phase 2)**: Depends on Setup completion
- **User Stories (Phase 3–5)**: Depend on Foundational completion
- **Polish (Phase 6)**: Depends on all user stories complete

### User Story Dependencies

- **US1 (P1)**: Starts after Foundational
- **US2 (P2)**: Starts after US1 checkpoint
- **US3 (P3)**: Starts after US2 checkpoint

### Parallel Opportunities

- Documentation tasks can be parallelized only when they touch different files; in this feature, most edits target `specs/020-minikube-bootstrap/quickstart.md` so run sequentially.

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (Setup)
2. Complete Phase 2 (Foundational)
3. Complete Phase 3 (US1)
4. Validate US1 using quickstart verification commands

### Incremental Delivery

1. Setup + Foundational
2. US1 → validate
3. US2 → validate
4. US3 → validate
5. Polish
