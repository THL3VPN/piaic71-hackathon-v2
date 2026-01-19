# Research Notes: Kubernetes Workload Deployments

**Date**: 2025-01-02

## Decisions

- **Decision**: Use minimal Deployment + ClusterIP Service manifests per component with single replicas.
- **Rationale**: Matches Step 7 scope and Minikube local development without external exposure.
- **Alternatives considered**: Helm charts (rejected for simplicity in this step).
