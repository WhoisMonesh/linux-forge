#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/inv.json
{
  "clientId": "LEGACY_DRIFT_IA240",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-inv-oidc",
    "environment": "production",
    "changeId": "ia240"
  }
}
EOF
