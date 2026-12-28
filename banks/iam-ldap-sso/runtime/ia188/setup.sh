#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/adm.json
{
  "clientId": "LEGACY_DRIFT_IA188",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-adm-oidc",
    "environment": "production",
    "changeId": "ia188"
  }
}
EOF
