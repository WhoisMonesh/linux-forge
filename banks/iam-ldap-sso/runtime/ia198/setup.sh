#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/blob.json
{
  "clientId": "LEGACY_DRIFT_IA198",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-blob-oidc",
    "environment": "production",
    "changeId": "ia198"
  }
}
EOF
