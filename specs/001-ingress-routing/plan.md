# Implementation Plan: Ingress Routing

**Branch**: `001-ingress-routing` | **Date**: 2026-01-11 | **Spec**: /home/aie/all_data/piaic71-hackathon-v2/specs/001-ingress-routing/spec.md
**Input**: Feature specification from `/specs/001-ingress-routing/spec.md`

**Note**: This template is filled in by the `/sp.plan` command. See `.specify/templates/commands/plan.md` for the execution workflow.

## Summary

Expose the app via a single local host using an NGINX Ingress with prefix routing for `/` to frontend and `/api` to backend, leaving MCP unexposed and avoiding TLS.

## Technical Context

**Language/Version**: YAML manifests (Kubernetes); Python 3.12+ remains for runtime services (unchanged)  
**Primary Dependencies**: Kubernetes, ingress-nginx addon in Minikube  
**Storage**: N/A (ingress only)  
**Testing**: Manual verification via kubectl, browser, curl (no automated tests added in this step)  
**Target Platform**: Local Minikube cluster (single-node)  
**Project Type**: Web application with backend + frontend services  
**Performance Goals**: N/A for ingress setup  
**Constraints**: Coverage ≥80%, type hints everywhere, ADR required for material decisions (no code changes planned); no TLS; no MCP exposure  
**Scale/Scope**: Single ingress resource in namespace `todo`

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- Tests are defined first (pytest), executed to red, then implemented to green; plan documents how TDD will be performed.
- Python 3.12+ with type hints everywhere; dataclasses are the default for structured data.
- UV is the package/environment manager; note any required system dependencies.
- Quality bars: all planned changes must maintain ≥80% coverage; add ADR references for any significant design choices.

## Project Structure

### Documentation (this feature)

```text
specs/001-ingress-routing/
├── plan.md              # This file (/sp.plan command output)
├── research.md          # Phase 0 output (/sp.plan command)
├── data-model.md        # Phase 1 output (/sp.plan command)
├── quickstart.md        # Phase 1 output (/sp.plan command)
├── contracts/           # Phase 1 output (/sp.plan command)
└── tasks.md             # Phase 2 output (/sp.tasks command - NOT created by /sp.plan)
```

### Source Code (repository root)

```text
k8s/
└── [ingress manifest added/updated here]
```

**Structure Decision**: Use the existing `k8s/` directory at repo root to store the ingress manifest; no application code changes.

## Phase 0: Outline & Research

### Unknowns

None. The spec defines host, namespace, ingress class, and routing rules.

### Decisions

Document ingress rules, prerequisites, and verification steps for Minikube with ingress-nginx.

## Phase 1: Design & Contracts

### Data Model

No data entities required for ingress configuration.

### Contracts

Document ingress routing rules and expected request paths as an interface contract.

### Quickstart

Provide commands to enable ingress-nginx, apply ingress manifest, and verify routing via host mapping.

### Agent Context Update

Run update script to keep agent context aligned with this feature.

## Constitution Check (Post-Design)

No violations. No new runtime code, no changes to test coverage requirements, and no ADR needed.
