#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cache.json
{
  "clientId": "LEGACY_DRIFT_IA201",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-cache-oidc",
    "environment": "production",
    "changeId": "ia201"
  }
}
EOF
