#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/crm.json
{
  "clientId": "LEGACY_DRIFT_IA211",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-crm-oidc",
    "environment": "production",
    "changeId": "ia211"
  }
}
EOF
