#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/ha.json
{
  "clientId": "LEGACY_DRIFT_IA233",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-ha-oidc",
    "environment": "production",
    "changeId": "ia233"
  }
}
EOF
