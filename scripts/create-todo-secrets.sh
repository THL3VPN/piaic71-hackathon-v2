#!/usr/bin/env bash
set -euo pipefail

# [Task]: T008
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

kubectl create secret generic todo-secrets \
  --from-literal=OPENAI_API_KEY="${OPENAI_API_KEY}" \
  --from-literal=DATABASE_URL="${DATABASE_URL}" \
  --from-literal=BETTER_AUTH_SECRET="${BETTER_AUTH_SECRET}" \
  -n "${NAMESPACE}" \
  --dry-run=client -o yaml | kubectl apply -f -

echo "Secret todo-secrets applied in namespace ${NAMESPACE}." >&2
