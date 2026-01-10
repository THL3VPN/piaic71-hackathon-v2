#!/usr/bin/env bash
set -euo pipefail

# [Task]: T008, T009
# [From]: specs/022-k8s-config-secrets/spec.md §Requirements

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="${ROOT_DIR}/.env"
NAMESPACE="todo"

if [[ ! -f "${ENV_FILE}" ]]; then
  echo "Missing .env at repo root: ${ENV_FILE}" >&2
  exit 1
fi

read_env_value() {
  local key="$1"
  local value
  value=$(grep -E "^${key}=" "${ENV_FILE}" | tail -n 1 | cut -d= -f2-)
  value=${value#\"}
  value=${value%\"}
  if [[ -z "${value}" ]]; then
    echo "Missing ${key} in ${ENV_FILE}" >&2
    exit 1
  fi
  printf '%s' "${value}"
}

OPENAI_API_KEY="$(read_env_value OPENAI_API_KEY)"
DATABASE_URL="$(read_env_value DATABASE_URL)"
BETTER_AUTH_SECRET="$(read_env_value BETTER_AUTH_SECRET)"
CHAT_MODEL_PROVIDER="$(read_env_value CHAT_MODEL_PROVIDER)"
CHAT_MODEL_NAME="$(read_env_value CHAT_MODEL_NAME)"
CHAT_HISTORY_LIMIT="$(read_env_value CHAT_HISTORY_LIMIT)"
NEXT_PUBLIC_BACKEND_URL="$(read_env_value NEXT_PUBLIC_BACKEND_URL)"

kubectl create secret generic todo-secrets \
  --from-literal=OPENAI_API_KEY="${OPENAI_API_KEY}" \
  --from-literal=DATABASE_URL="${DATABASE_URL}" \
  --from-literal=BETTER_AUTH_SECRET="${BETTER_AUTH_SECRET}" \
  -n "${NAMESPACE}" \
  --dry-run=client -o yaml | kubectl apply -f -

kubectl create configmap todo-config \
  --from-literal=CHAT_MODEL_PROVIDER="${CHAT_MODEL_PROVIDER}" \
  --from-literal=CHAT_MODEL_NAME="${CHAT_MODEL_NAME}" \
  --from-literal=CHAT_HISTORY_LIMIT="${CHAT_HISTORY_LIMIT}" \
  --from-literal=NEXT_PUBLIC_BACKEND_URL="${NEXT_PUBLIC_BACKEND_URL}" \
  -n "${NAMESPACE}" \
  --dry-run=client -o yaml | kubectl apply -f -

echo "Secret todo-secrets and configmap todo-config applied in namespace ${NAMESPACE}." >&2
