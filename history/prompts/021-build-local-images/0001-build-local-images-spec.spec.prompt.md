---
id: 0001
title: build local images spec
stage: spec
date: 2026-01-09T17:32:03+05:00
surface: codex-cli
model: gpt-5
feature: 021-build-local-images
branch: 021-build-local-images
user: user
command: /sp.specify
labels: [spec]
links:
  spec: specs/021-build-local-images/spec.md
  ticket: 
  adr: 
  pr: 
files:
  - specs/021-build-local-images/spec.md
  - specs/021-build-local-images/checklists/requirements.md
tests:
  - Not run (specification)
---

## Prompt

## User Input

```text
promts-provided/phase4/step4
```

You **MUST** consider the user input before proceeding (if not empty).

## Outline

The text the user typed after `/sp.specify` in the triggering message **is** the feature description. Assume you always have it available in this conversation even if `promts-provided/phase4/step4` appears literally below. Do not ask the user to repeat it unless they provided an empty command.

Given that feature description, do this:

1. **Generate a concise short name** (2-4 words) for the branch:
   - Analyze the feature description and extract the most meaningful keywords
   - Create a 2-4 word short name that captures the essence of the feature
   - Use action-noun format when possible (e.g., "add-user-auth", "fix-payment-bug")
   - Preserve technical terms and acronyms (OAuth2, API, JWT, etc.)
   - Keep it concise but descriptive enough to understand the feature at a glance

2. **Check for existing branches before creating new one**:
   - Fetch remote branches
   - Find highest number for short-name across remote, local, and specs
   - Determine next available number
   - Run create-new-feature.sh with number and short-name

3. Load `.specify/templates/spec-template.md` to understand required sections.

4. Follow execution flow to extract requirements, user scenarios, and success criteria.

5. Write the specification to SPEC_FILE using the template structure.

6. Create and validate specification quality checklist.

7. Report completion with branch name, spec file path, checklist results, and readiness for next phase.

## Response snapshot

Created the spec and requirements checklist for Phase IV Step 4 (local image builds), using branch `021-build-local-images` and the provided template.

## Outcome

- ✅ Impact: Spec and checklist created for Phase IV Step 4.
- 🧪 Tests: Not run (specification).
- 📁 Files: `specs/021-build-local-images/spec.md`, `specs/021-build-local-images/checklists/requirements.md`.
- 🔁 Next prompts: /sp.plan
- 🧠 Reflection: Kept spec focused on outcomes and build readiness without extra implementation detail.

## Evaluation notes (flywheel)

- Failure modes observed: None.
- Graders run and results (PASS/FAIL): Not run.
- Prompt variant (if applicable): 
- Next experiment (smallest change to try): N/A
