#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/idx.json
{
  "clientId": "LEGACY_DRIFT_IA237",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-idx-oidc",
    "environment": "production",
    "changeId": "ia237"
  }
}
EOF
