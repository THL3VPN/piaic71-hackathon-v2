# Research: Ingress Routing

## Decision: Use ingress-nginx with single host and prefix paths

**Rationale**: The spec requires a single local host with prefix-based routing to existing services, which matches ingress-nginx defaults and avoids rewrites.

**Alternatives considered**:
- Separate hostnames for frontend and backend (rejected: violates single-host requirement).
- NodePort services without ingress (rejected: does not provide host-based routing).
