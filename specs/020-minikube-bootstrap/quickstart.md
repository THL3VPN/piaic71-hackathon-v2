# Quickstart: Minikube Bootstrap

## Prerequisites

- Minikube installed
- kubectl installed
- Docker running

## Steps

1) Start the cluster:

   minikube start

2) Enable ingress:

   minikube addons enable ingress

   Note: Safe to rerun if the ingress addon is already enabled.

3) Create the application namespace (replace NAME if required):

   kubectl create namespace app || true

   Note: Safe to rerun if the namespace already exists.

4) Configure Docker to build inside Minikube:

   eval "$(minikube docker-env)"

   Note: Ensure Docker is running before switching the environment.

## Verification

- Check cluster:

  kubectl get nodes

- Check ingress pods:

  kubectl get pods -n ingress-nginx

- Check namespace:

  kubectl get namespace app

## Success Criteria Mapping

- SC-001: `kubectl get nodes` and `kubectl get pods -n ingress-nginx` report ready resources.
- SC-002: `kubectl get namespace app` returns the namespace.
- SC-003: `eval "$(minikube docker-env)"` followed by `docker ps` succeeds.
- SC-004: Re-running steps 2–4 completes without errors.
