#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/evt.json
{
  "clientId": "LEGACY_DRIFT_IA219",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-evt-oidc",
    "environment": "production",
    "changeId": "ia219"
  }
}
EOF
