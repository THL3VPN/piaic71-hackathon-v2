# Research Notes: Build Local Images

## Decisions

### Decision 1: Use Minikube Docker daemon for local builds
- Rationale: Ensures images are available inside the local cluster without registry pushes.
- Alternatives considered: Local registry or remote registry push.

### Decision 2: Fixed `:dev` tags for all images
- Rationale: Simplifies local iteration and keeps deployment references consistent.
- Alternatives considered: Unique timestamped tags.

### Decision 3: Manual verification via `docker images` listing
- Rationale: Lightweight confirmation aligned with documentation-only scope.
- Alternatives considered: Automated scripts or CI checks (out of scope).
