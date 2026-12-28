#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/gw.json
{
  "clientId": "LEGACY_DRIFT_IA232",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-gw-oidc",
    "environment": "production",
    "changeId": "ia232"
  }
}
EOF
