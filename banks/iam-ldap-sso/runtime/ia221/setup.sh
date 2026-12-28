#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/fed.json
{
  "clientId": "LEGACY_DRIFT_IA221",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-fed-oidc",
    "environment": "production",
    "changeId": "ia221"
  }
}
EOF
