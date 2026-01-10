---
id: 0002
title: build local images plan
stage: plan
date: 2026-01-09T17:38:40+05:00
surface: codex-cli
model: gpt-5
feature: 021-build-local-images
branch: 021-build-local-images
user: user
command: /sp.plan
labels: [planning]
links:
  spec: specs/021-build-local-images/spec.md
  ticket: 
  adr: 
  pr: 
files:
  - specs/021-build-local-images/plan.md
  - specs/021-build-local-images/research.md
  - specs/021-build-local-images/data-model.md
  - specs/021-build-local-images/contracts/README.md
  - specs/021-build-local-images/quickstart.md
  - AGENTS.md
tests:
  - Not run (documentation-only changes)
---

## Prompt

## User Input

```text

```

You **MUST** consider the user input before proceeding (if not empty).

## Outline

1. **Setup**: Run `.specify/scripts/bash/setup-plan.sh --json` from repo root and parse JSON for FEATURE_SPEC, IMPL_PLAN, SPECS_DIR, BRANCH. For single quotes in args like "I'm Groot", use escape syntax: e.g 'I'\''m Groot' (or double-quote if possible: "I'm Groot").

2. **Load context**: Read FEATURE_SPEC and `.specify/memory/constitution.md`. Load IMPL_PLAN template (already copied).

3. **Execute plan workflow**: Follow the structure in IMPL_PLAN template to:
   - Fill Technical Context (mark unknowns as "NEEDS CLARIFICATION")
   - Fill Constitution Check section from constitution
   - Evaluate gates (ERROR if violations unjustified)
   - Phase 0: Generate research.md (resolve all NEEDS CLARIFICATION)
   - Phase 1: Generate data-model.md, contracts/, quickstart.md
   - Phase 1: Update agent context by running the agent script
   - Re-evaluate Constitution Check post-design

4. **Stop and report**: Command ends after Phase 2 planning. Report branch, IMPL_PLAN path, and generated artifacts.

## Response snapshot

Filled the plan for local image builds and generated research, data model, contracts README, and quickstart artifacts; agent context updated.

## Outcome

- ✅ Impact: Plan and Phase 0/1 artifacts generated for build-local-images.
- 🧪 Tests: Not run (documentation-only changes).
- 📁 Files: Updated plan and added research, data model, contracts README, quickstart; agent context updated.
- 🔁 Next prompts: /sp.tasks
- 🧠 Reflection: Kept scope documentation-only and aligned with spec criteria.

## Evaluation notes (flywheel)

- Failure modes observed: None.
- Graders run and results (PASS/FAIL): Not run.
- Prompt variant (if applicable): 
- Next experiment (smallest change to try): N/A
