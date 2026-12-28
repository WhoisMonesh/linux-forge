#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/auto.json
{
  "clientId": "LEGACY_DRIFT_IA194",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-auto-oidc",
    "environment": "production",
    "changeId": "ia194"
  }
}
EOF
