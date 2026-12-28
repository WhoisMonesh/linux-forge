#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/auth.json
{
  "clientId": "LEGACY_DRIFT_IA193",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-auth-oidc",
    "environment": "production",
    "changeId": "ia193"
  }
}
EOF
