#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/core.json
{
  "clientId": "LEGACY_DRIFT_IA210",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-core-oidc",
    "environment": "production",
    "changeId": "ia210"
  }
}
EOF
