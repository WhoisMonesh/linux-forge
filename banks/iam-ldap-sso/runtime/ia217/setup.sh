#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/edge.json
{
  "clientId": "LEGACY_DRIFT_IA217",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-edge-oidc",
    "environment": "production",
    "changeId": "ia217"
  }
}
EOF
