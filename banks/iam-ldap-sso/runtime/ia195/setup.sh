#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/bak.json
{
  "clientId": "LEGACY_DRIFT_IA195",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-bak-oidc",
    "environment": "production",
    "changeId": "ia195"
  }
}
EOF
