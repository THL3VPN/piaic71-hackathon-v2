# Feature Specification: Kubernetes Workload Deployments

**Feature Branch**: `[023-k8s-app-deploy]`  
**Created**: 2025-01-02  
**Status**: Draft  
**Input**: User description: "promts-provided/phase4/step7"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Deploy application components (Priority: P1)

As an operator, I can deploy frontend, backend, and MCP components into the cluster so the application runs inside the `todo` namespace.

**Why this priority**: Without deployments, the application is not runnable in the cluster.

**Independent Test**: All three deployments are created and pods reach Running/Ready state.

**Acceptance Scenarios**:

1. **Given** required images and configuration exist, **When** deployments are applied, **Then** all component pods run in the `todo` namespace.
2. **Given** services are created, **When** the operator queries service discovery, **Then** services resolve to the correct pods.

---

### User Story 2 - Internal service communication (Priority: P2)

As an operator, I can ensure the backend reaches the MCP service through cluster networking so tool calls work internally.

**Why this priority**: The backend relies on MCP for task operations.

**Independent Test**: Backend can resolve the MCP service hostname and connect on the expected port.

**Acceptance Scenarios**:

1. **Given** backend and MCP services exist, **When** backend runs, **Then** it can reach the MCP service by its cluster address.

---

### User Story 3 - Runtime configuration injection (Priority: P3)

As an operator, I can inject required configuration into each component so the application starts with the correct settings.

**Why this priority**: Missing configuration causes crashes or incorrect routing.

**Independent Test**: Each component starts with required environment values provided by cluster configuration objects.

**Acceptance Scenarios**:

1. **Given** configuration objects exist, **When** deployments start, **Then** each component receives the correct values.

---

### Edge Cases

- What happens when a required image is missing from the cluster?
- How does the system behave if a required configuration key is absent?

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The system MUST deploy three components: frontend, backend, and MCP server, into the `todo` namespace.
- **FR-002**: The system MUST expose each component with an internal cluster service for service discovery.
- **FR-003**: The backend MUST be configured to reach the MCP service via internal cluster networking.
- **FR-004**: Sensitive configuration MUST be injected into backend via cluster secrets.
- **FR-005**: Non-sensitive configuration MUST be injected via cluster configuration objects.
- **FR-006**: Each deployment MUST run a single replica for this step.
- **FR-007**: Each deployment MUST write logs to stdout/stderr for inspection.
- **FR-008**: Health checking MUST be defined for backend and MCP components.

### Key Entities *(include if feature involves data)*

- **Deployment**: Defines workload for each component with replica count and configuration.
- **Service**: Provides stable internal address for each component.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: All three deployments reach Ready state with 1/1 available pods.
- **SC-002**: All three services resolve within the namespace.
- **SC-003**: Backend can connect to MCP using the internal service address.
- **SC-004**: No pods are in CrashLoopBackOff after deployment.
