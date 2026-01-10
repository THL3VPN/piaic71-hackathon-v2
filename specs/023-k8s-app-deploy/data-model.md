# Data Model: Kubernetes Workload Deployments

## Entity: Deployment

- **Purpose**: Runs a component workload with replica count and configuration.
- **Attributes**: name, labels, container image, ports, env injection, probes.

## Entity: Service

- **Purpose**: Provides stable internal DNS and port mapping for a component.
- **Attributes**: name, selector labels, ports, type (ClusterIP).
