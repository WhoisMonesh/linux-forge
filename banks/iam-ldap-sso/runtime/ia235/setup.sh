#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/hr.json
{
  "clientId": "LEGACY_DRIFT_IA235",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-hr-oidc",
    "environment": "production",
    "changeId": "ia235"
  }
}
EOF
