# Implementation Plan: Build Local Images

**Branch**: `021-build-local-images` | **Date**: 2026-01-09 | **Spec**: `specs/021-build-local-images/spec.md`
**Input**: Feature specification from `specs/021-build-local-images/spec.md`

**Note**: This template is filled in by the `/sp.plan` command. See `.specify/templates/commands/plan.md` for the execution workflow.

## Summary

Document and standardize local image build steps for frontend, backend, and MCP services using Minikube’s Docker daemon with dev tags and verification commands.

## Technical Context

**Language/Version**: Bash/CLI documentation (no runtime code changes)  
**Primary Dependencies**: Minikube, kubectl, Docker CLI  
**Storage**: N/A  
**Testing**: Manual verification steps only (no pytest scope)  
**Target Platform**: Developer workstation using Minikube  
**Project Type**: Web application repo with backend + frontend services  
**Performance Goals**: N/A  
**Constraints**: Steps must be idempotent, no registry push, dev tags fixed, Dockerfiles required  
**Scale/Scope**: Single developer environment

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- Tests are defined first (pytest), executed to red, then implemented to green; plan documents how TDD will be performed.
  - Not applicable: documentation-only changes.
- Python 3.12+ with type hints everywhere; dataclasses are the default for structured data.
  - Not applicable: no Python runtime code changes.
- UV is the package/environment manager; note any required system dependencies.
  - System dependencies: Minikube, kubectl, Docker.
- Quality bars: all planned changes must maintain ≥80% coverage; add ADR references for any significant design choices.
  - No coverage impact expected; no ADR required for documentation-only changes.

## Project Structure

### Documentation (this feature)

```text
specs/[###-feature]/
├── plan.md              # This file (/sp.plan command output)
├── research.md          # Phase 0 output (/sp.plan command)
├── data-model.md        # Phase 1 output (/sp.plan command)
├── quickstart.md        # Phase 1 output (/sp.plan command)
├── contracts/           # Phase 1 output (/sp.plan command)
└── tasks.md             # Phase 2 output (/sp.tasks command - NOT created by /sp.plan)
```

### Source Code (repository root)
```text
src/
├── models/
├── services/
├── cli/
└── lib/

tests/
├── contract/
├── integration/
└── unit/

frontend/
└── app/

mcp_server/
└── app.py

Dockerfile
frontend/Dockerfile
mcp_server/Dockerfile
```

**Structure Decision**: Use existing backend (`src/`), frontend (`frontend/`), and MCP (`mcp_server/`) directories; documentation lives under `specs/021-build-local-images/`.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| None | N/A | N/A |
