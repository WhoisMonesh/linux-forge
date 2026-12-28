#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cli.json
{
  "clientId": "LEGACY_DRIFT_IA208",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-cli-oidc",
    "environment": "production",
    "changeId": "ia208"
  }
}
EOF
