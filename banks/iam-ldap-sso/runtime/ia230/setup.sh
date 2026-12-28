#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/gql.json
{
  "clientId": "LEGACY_DRIFT_IA230",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-gql-oidc",
    "environment": "production",
    "changeId": "ia230"
  }
}
EOF
