#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/file.json
{
  "clientId": "LEGACY_DRIFT_IA222",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-file-oidc",
    "environment": "production",
    "changeId": "ia222"
  }
}
EOF
