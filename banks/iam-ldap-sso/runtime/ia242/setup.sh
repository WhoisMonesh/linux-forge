#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/key.json
{
  "clientId": "LEGACY_DRIFT_IA242",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-key-oidc",
    "environment": "production",
    "changeId": "ia242"
  }
}
EOF
