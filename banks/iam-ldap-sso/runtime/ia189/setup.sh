#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/alert.json
{
  "clientId": "LEGACY_DRIFT_IA189",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-alert-oidc",
    "environment": "production",
    "changeId": "ia189"
  }
}
EOF
