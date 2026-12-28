#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/db.json
{
  "clientId": "LEGACY_DRIFT_IA214",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-db-oidc",
    "environment": "production",
    "changeId": "ia214"
  }
}
EOF
