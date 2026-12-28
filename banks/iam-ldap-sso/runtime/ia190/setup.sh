#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/api.json
{
  "clientId": "LEGACY_DRIFT_IA190",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-api-oidc",
    "environment": "production",
    "changeId": "ia190"
  }
}
EOF
