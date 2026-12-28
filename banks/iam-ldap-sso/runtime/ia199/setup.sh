#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/boot.json
{
  "clientId": "LEGACY_DRIFT_IA199",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-boot-oidc",
    "environment": "production",
    "changeId": "ia199"
  }
}
EOF
