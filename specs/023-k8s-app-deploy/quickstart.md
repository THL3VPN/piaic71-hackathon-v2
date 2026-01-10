# Quickstart: Deploy Application Workloads

## Preconditions

- Minikube is running.
- Namespace `todo` exists.
- Images `todo-frontend:dev`, `todo-backend:dev`, and `todo-mcp:dev` exist in Minikube.
- `todo-secrets` and `todo-config` exist.
- Docker CLI points to Minikube’s Docker daemon.

## Apply Manifests

```bash
kubectl apply -f k8s/all.yaml -n todo
```

Or apply individually:

```bash
kubectl apply -f k8s/todo-mcp.yaml -n todo
kubectl apply -f k8s/todo-backend.yaml -n todo
kubectl apply -f k8s/todo-frontend.yaml -n todo
```

## Verify

```bash
kubectl get deployments -n todo
kubectl rollout status deploy/todo-mcp -n todo
kubectl rollout status deploy/todo-backend -n todo
kubectl rollout status deploy/todo-frontend -n todo
kubectl get pods -n todo
kubectl get services -n todo
kubectl logs deploy/todo-backend -n todo
kubectl logs deploy/todo-mcp -n todo
kubectl logs deploy/todo-frontend -n todo
```

kubectl apply -f k8s/all.yaml -n todo
kubectl delete -f k8s/all.yaml -n todo

## Notes

- Services are ClusterIP only; external access is handled in Step 8.
- Restart deployments after configuration changes.
