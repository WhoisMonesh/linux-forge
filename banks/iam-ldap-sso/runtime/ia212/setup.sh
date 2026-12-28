#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cron.json
{
  "clientId": "LEGACY_DRIFT_IA212",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-cron-oidc",
    "environment": "production",
    "changeId": "ia212"
  }
}
EOF
