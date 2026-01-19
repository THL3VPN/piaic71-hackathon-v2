# Feature Specification: Ingress Routing

**Feature Branch**: `001-ingress-routing`  
**Created**: 2026-01-11  
**Status**: Draft  
**Input**: User description: "promts-provided/phase4/step8"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Single Host Access (Priority: P1)

As a developer, I want to access the app using a single local host so I can open the UI and reach the API without switching domains.

**Why this priority**: This is the core outcome of the step and enables local browser access.

**Independent Test**: Can be tested by resolving the host and loading the root path in a browser.

**Acceptance Scenarios**:

1. **Given** the local host mapping exists, **When** I open the host root path, **Then** the frontend is served.
2. **Given** the local host mapping exists, **When** I request the API path prefix, **Then** the request reaches the backend service.

---

### User Story 2 - Predictable Routing (Priority: P2)

As a developer, I want predictable path-based routing so UI and API traffic go to the correct services.

**Why this priority**: Consistent routing prevents confusion and supports repeatable validation.

**Independent Test**: Can be tested by hitting the root path and an /api path and verifying each reaches the intended service.

**Acceptance Scenarios**:

1. **Given** the routing rules are applied, **When** I request `/`, **Then** the frontend service handles the request.
2. **Given** the routing rules are applied, **When** I request `/api/*`, **Then** the backend service handles the request.

---

### Edge Cases

- What happens when the ingress address is not assigned yet?
- How does the system behave when the local host entry is missing or incorrect?
- What happens when the backend does not serve routes under `/api`?

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST expose a single local host for accessing the application.
- **FR-002**: Requests to `/` MUST route to the frontend service.
- **FR-003**: Requests to `/api/*` MUST route to the backend service.
- **FR-004**: Path matching MUST be prefix-based for `/api`.
- **FR-005**: MCP service MUST NOT be externally exposed via this routing.
- **FR-006**: The routing MUST NOT require path rewriting.
- **FR-007**: TLS/HTTPS MUST NOT be included in this step.

### Assumptions

- The local host entry can be configured to map the host to the cluster IP.
- The frontend and backend services are healthy and reachable within the cluster.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: The frontend is accessible at the single local host without a 404 response at `/`.
- **SC-002**: Backend API routes under `/api/*` return a non-404 response via the same host.
- **SC-003**: Requests to non-API paths do not reach the backend service.
- **SC-004**: No external route exists for the MCP service through the host.
