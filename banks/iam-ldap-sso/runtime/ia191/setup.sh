#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/app.json
{
  "clientId": "LEGACY_DRIFT_IA191",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-app-oidc",
    "environment": "production",
    "changeId": "ia191"
  }
}
EOF
