# Quickstart: Ingress Routing

## Prerequisites

- Minikube running.
- ingress-nginx addon enabled.
- Namespace `todo` exists.
- Services `todo-frontend` and `todo-backend` are healthy.

## Verify prerequisites

```sh
minikube status
minikube addons list | rg ingress
kubectl get ns todo
kubectl get svc -n todo todo-frontend todo-backend
kubectl get pods -n ingress-nginx
```

## Enable ingress-nginx (if needed)

```sh
minikube addons enable ingress
```

## Apply ingress manifest

```sh
kubectl apply -f k8s/todo-ingress.yaml -n todo
```

## Verify ingress

```sh
kubectl get ingress todo-ingress -n todo
kubectl describe ingress todo-ingress -n todo
```

## Map host

1. Get Minikube IP:

```sh
minikube ip
```

2. Add host entry:

```
<MINIKUBE_IP>  todo.local
```

## Validate routing

```sh
curl -i http://todo.local/
curl -i http://todo.local/api/health
```

(If `/api/chat` is POST-only, a non-404 response is acceptable.)

## Troubleshooting

- Ingress has no address: wait for ingress controller pods; re-check `kubectl get pods -n ingress-nginx`.
- 404 from frontend: confirm `todo-frontend` service name and port 3000.
- 404 from backend: confirm `todo-backend` service name and port 8000 and that backend routes live under `/api`.
- Connection refused: verify `todo.local` maps to current `minikube ip`.

## Validation Notes

- 2026-01-11: `todo-backend` service missing in namespace `todo` during validation.
