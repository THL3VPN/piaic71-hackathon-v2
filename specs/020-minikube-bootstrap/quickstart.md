# Quickstart: Minikube Bootstrap

## Prerequisites

- `minikube` installed and available in PATH
- `kubectl` installed and available in PATH
- Docker installed and running

## Step 1: Start Minikube and enable ingress

```bash
minikube start
minikube addons enable ingress
```

Verify:

```bash
minikube status
kubectl get namespace ingress-nginx
kubectl get pods -n ingress-nginx
```

## Step 2: Create application namespace

```bash
kubectl create namespace todo
kubectl get namespace todo
```

## Step 3: Point Docker to Minikube

```bash
eval $(minikube docker-env)
echo $DOCKER_HOST
docker info
```

## Success Checks

- At least one ingress controller pod is `Running`
- `todo` namespace exists
- Docker commands succeed with Minikube context
