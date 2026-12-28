#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/bus.json
{
  "clientId": "LEGACY_DRIFT_IA200",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-bus-oidc",
    "environment": "production",
    "changeId": "ia200"
  }
}
EOF
