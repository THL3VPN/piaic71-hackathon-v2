# Quickstart: Kubernetes Config & Secrets

## Preconditions

- Minikube is running.
- Namespace `todo` exists.
- You have valid values for all sensitive keys.

## Create Secret

```bash
kubectl create secret generic todo-secrets \
  --from-literal=OPENAI_API_KEY=<value> \
  --from-literal=DATABASE_URL=<value> \
  --from-literal=BETTER_AUTH_SECRET=<value> \
  -n todo
```

Or use the helper script (reads values from `.env` at repo root) to apply both Secret and ConfigMap:

```bash
./scripts/create-todo-secrets.sh
```

## Create ConfigMap

```bash
kubectl create configmap todo-config \
  --from-literal=CHAT_MODEL_PROVIDER=openai \
  --from-literal=CHAT_MODEL_NAME=gpt-4o-mini \
  --from-literal=CHAT_HISTORY_LIMIT=50 \
  --from-literal=NEXT_PUBLIC_BACKEND_URL=/api \
  -n todo
```

## Verify

```bash
kubectl get secret todo-secrets -n todo
kubectl describe secret todo-secrets -n todo
kubectl get configmap todo-config -n todo
kubectl describe configmap todo-config -n todo
```

## Notes

- Do not commit secret values to source control.
- Rotate secrets by deleting and recreating the Secret.
