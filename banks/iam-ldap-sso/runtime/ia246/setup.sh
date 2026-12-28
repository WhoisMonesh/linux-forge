#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/map.json
{
  "clientId": "LEGACY_DRIFT_IA246",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-map-oidc",
    "environment": "production",
    "changeId": "ia246"
  }
}
EOF
