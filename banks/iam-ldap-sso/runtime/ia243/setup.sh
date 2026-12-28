#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/kiosk.json
{
  "clientId": "LEGACY_DRIFT_IA243",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-kiosk-oidc",
    "environment": "production",
    "changeId": "ia243"
  }
}
EOF
