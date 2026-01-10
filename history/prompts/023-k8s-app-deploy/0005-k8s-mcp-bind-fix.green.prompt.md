---
id: 0005
title: k8s mcp bind fix
stage: green
date: ${DATE}
surface: cli
model: gpt-5
feature: 023-k8s-app-deploy
branch: 023-k8s-app-deploy
user: user
command: fix-mcp-probe
labels: [execute]
links:
  spec: /home/aie/all_data/piaic71-hackathon-v2/specs/023-k8s-app-deploy/spec.md
  ticket: ""
  adr: ""
  pr: ""
files:
  - /home/aie/all_data/piaic71-hackathon-v2/k8s/todo-mcp.yaml
  - /home/aie/all_data/piaic71-hackathon-v2/specs/023-k8s-app-deploy/tasks.md
tests:
  - "not run (manifest change)"
---

## Prompt

User reported MCP pod restarts due to liveness/readiness probe connection refused.

## Response snapshot

Set MCP_SERVER_URL to bind 0.0.0.0 in the MCP deployment to ensure probes can connect, and marked task T012 complete.

## Outcome

- ✅ Impact: MCP pod should bind to all interfaces and pass probes.
- 🧪 Tests: not run (manifest-only change)
- 📁 Files: k8s/todo-mcp.yaml, tasks.md updated
- 🔁 Next prompts: reapply manifest
- 🧠 Reflection: Avoided code changes by configuring host via env.

## Evaluation notes (flywheel)

- Failure modes observed: none
- Graders run and results (PASS/FAIL): not run
- Prompt variant (if applicable): none
- Next experiment (smallest change to try): n/a
