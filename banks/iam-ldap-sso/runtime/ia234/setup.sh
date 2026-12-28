#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/hook.json
{
  "clientId": "LEGACY_DRIFT_IA234",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-hook-oidc",
    "environment": "production",
    "changeId": "ia234"
  }
}
EOF
