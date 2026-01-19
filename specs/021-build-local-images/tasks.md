# Tasks: Build Local Images

**Input**: Design documents from `specs/021-build-local-images/`
**Prerequisites**: plan.md (required), spec.md (required), research.md, data-model.md, contracts/, quickstart.md

**Tests**: No automated tests required (documentation-only feature); manual verification steps captured in `specs/021-build-local-images/quickstart.md`.

**Organization**: Tasks are grouped by user story to enable independent completion and validation.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (e.g., US1, US2)
- Include exact file paths in descriptions

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Documentation scaffolding for the feature

- [X] T001 Create quickstart structure for build steps in `specs/021-build-local-images/quickstart.md`
- [X] T002 Capture research decisions in `specs/021-build-local-images/research.md`
- [X] T003 Record “no entities” in `specs/021-build-local-images/data-model.md`
- [X] T004 Note no API contracts in `specs/021-build-local-images/contracts/README.md`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Baseline prerequisites and verification steps

- [X] T005 Document prerequisites (Minikube running, Docker daemon targeting) in `specs/021-build-local-images/quickstart.md`
- [X] T006 Document verification command and expected tags in `specs/021-build-local-images/quickstart.md`

**Checkpoint**: Quickstart includes prerequisites and verification steps

---

## Phase 3: User Story 1 - Build local application images (Priority: P1) 🎯 MVP

**Goal**: Document build commands for frontend, backend, and MCP images with dev tags.

**Independent Test**: Build steps complete and images exist locally with expected tags.

- [X] T007 [US1] Add frontend build command in `specs/021-build-local-images/quickstart.md`
- [X] T008 [US1] Add backend build command in `specs/021-build-local-images/quickstart.md`
- [X] T009 [US1] Add MCP build command in `specs/021-build-local-images/quickstart.md`
- [X] T010 [US1] Add rerun-safe note for dev tags in `specs/021-build-local-images/quickstart.md`
- [X] T015 [US1] Create backend Dockerfile in `Dockerfile`
- [X] T016 [US1] Create frontend Dockerfile in `frontend/Dockerfile`
- [X] T017 [US1] Create MCP Dockerfile in `mcp_server/Dockerfile`

**Checkpoint**: US1 build commands documented

---

## Phase 4: User Story 2 - Verify images are available for deployments (Priority: P2)

**Goal**: Document image verification to confirm expected tags exist.

**Independent Test**: `docker images | grep todo-` lists all expected tags.

- [X] T011 [US2] Add verification command in `specs/021-build-local-images/quickstart.md`
- [X] T012 [US2] Add expected tag list in `specs/021-build-local-images/quickstart.md`

**Checkpoint**: US2 verification documented

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Final consistency pass and readiness notes

- [X] T013 Normalize wording and ordering across `specs/021-build-local-images/quickstart.md`
- [X] T014 Ensure success criteria mapping is reflected in `specs/021-build-local-images/quickstart.md`

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies
- **Foundational (Phase 2)**: Depends on Setup completion
- **User Stories (Phase 3–4)**: Depend on Foundational completion
- **Polish (Phase 5)**: Depends on all user stories complete

### User Story Dependencies

- **US1 (P1)**: Starts after Foundational
- **US2 (P2)**: Starts after US1 checkpoint

### Parallel Opportunities

- Documentation tasks can be parallelized only when they touch different files; in this feature, most edits target `specs/021-build-local-images/quickstart.md` so run sequentially.

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (Setup)
2. Complete Phase 2 (Foundational)
3. Complete Phase 3 (US1)
4. Validate US1 via quickstart verification

### Incremental Delivery

1. Setup + Foundational
2. US1 → validate
3. US2 → validate
4. Polish
