#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/log.json
{
  "clientId": "LEGACY_DRIFT_IA244",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-log-oidc",
    "environment": "production",
    "changeId": "ia244"
  }
}
EOF
