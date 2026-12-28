#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/bill.json
{
  "clientId": "LEGACY_DRIFT_IA197",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-bill-oidc",
    "environment": "production",
    "changeId": "ia197"
  }
}
EOF
