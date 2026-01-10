# Data Model: Kubernetes Config & Secrets

## Entity: Secret

- **Purpose**: Store sensitive configuration values.
- **Keys**:
  - OPENAI_API_KEY
  - DATABASE_URL
  - BETTER_AUTH_SECRET
- **Rules**: Values are sensitive; must not be committed to source control.

## Entity: ConfigMap

- **Purpose**: Store non-sensitive configuration values.
- **Keys**:
  - CHAT_MODEL_PROVIDER
  - CHAT_MODEL_NAME
  - CHAT_HISTORY_LIMIT
  - NEXT_PUBLIC_BACKEND_URL
- **Rules**: Values are non-sensitive and safe for config distribution.
