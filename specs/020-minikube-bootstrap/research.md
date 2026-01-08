# Research: Minikube Bootstrap

## Decision 1: Use Minikube with NGINX ingress addon

**Decision**: Start Minikube and enable the built-in NGINX ingress addon.

**Rationale**: This is the simplest local Kubernetes setup that includes ingress routing and is widely supported in developer workflows.

**Alternatives considered**:
- Kind with ingress controller (more setup steps)
- Docker Desktop Kubernetes (platform-dependent)

## Decision 2: Use a dedicated `todo` namespace

**Decision**: Create and reuse a `todo` namespace for all Phase IV workloads.

**Rationale**: Namespacing keeps resources isolated and aligns with upcoming deployment steps.

**Alternatives considered**:
- Use the default namespace (less isolation)

## Decision 3: Build images inside Minikube

**Decision**: Use `eval $(minikube docker-env)` to target Minikube's Docker daemon.

**Rationale**: Avoids the need for a registry during local development and keeps the workflow fast.

**Alternatives considered**:
- Push images to a registry (slower, adds credentials)
