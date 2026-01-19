# Research Notes: Minikube Bootstrap

## Decisions

### Decision 1: Use Minikube ingress addon
- Rationale: Built-in addon is the fastest path to a working ingress controller for local dev.
- Alternatives considered: NGINX ingress manual install via Helm; kubectl apply of upstream manifests.

### Decision 2: Dedicated namespace for app resources
- Rationale: Keeps later manifests isolated and repeatable; aligns with Phase IV expectations.
- Alternatives considered: Using default namespace only.

### Decision 3: Build images inside Minikube runtime
- Rationale: Avoids local registry setup; allows immediate pod usage of built images.
- Alternatives considered: Pushing to a local registry or remote registry.
