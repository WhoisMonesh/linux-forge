#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/fin.json
{
  "clientId": "LEGACY_DRIFT_IA223",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-fin-oidc",
    "environment": "production",
    "changeId": "ia223"
  }
}
EOF
