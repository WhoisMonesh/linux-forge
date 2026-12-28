#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cms.json
{
  "clientId": "LEGACY_DRIFT_IA209",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-cms-oidc",
    "environment": "production",
    "changeId": "ia209"
  }
}
EOF
