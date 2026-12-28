#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/docs.json
{
  "clientId": "LEGACY_DRIFT_IA216",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-docs-oidc",
    "environment": "production",
    "changeId": "ia216"
  }
}
EOF
