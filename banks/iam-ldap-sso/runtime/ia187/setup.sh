#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/acct.json
{
  "clientId": "LEGACY_DRIFT_IA187",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-acct-oidc",
    "environment": "production",
    "changeId": "ia187"
  }
}
EOF
