#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/batch.json
{
  "clientId": "LEGACY_DRIFT_IA196",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-batch-oidc",
    "environment": "production",
    "changeId": "ia196"
  }
}
EOF
