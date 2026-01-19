# Quickstart: Build Local Images

## Prerequisites

- Minikube is running
- Docker CLI targets Minikube’s Docker daemon
- Dockerfiles are present for all components

## Build Steps

1) Build frontend image:

   docker build -t todo-frontend:dev ./frontend

2) Build backend image:

   docker build -t todo-backend:dev .

3) Build MCP server image:

   docker build -t todo-mcp:dev -f mcp_server/Dockerfile .

   Note: Rebuilding with the same `:dev` tag replaces the existing image.

## Verification

- List images and confirm tags:

  docker images | grep todo-

- Expected tags:

  todo-frontend:dev
  todo-backend:dev
  todo-mcp:dev

## Success Criteria Mapping

- SC-001: All three images appear in the `docker images` output with `:dev` tags.
- SC-002: Single listing command confirms image presence.
- SC-003: Re-running build steps replaces existing dev-tag images.
- SC-004: Subsequent deployments can use `imagePullPolicy: IfNotPresent`.
