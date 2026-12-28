#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/data.json
{
  "clientId": "LEGACY_DRIFT_IA213",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-data-oidc",
    "environment": "production",
    "changeId": "ia213"
  }
}
EOF
