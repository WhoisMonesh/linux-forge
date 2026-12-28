#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/flow.json
{
  "clientId": "LEGACY_DRIFT_IA225",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-flow-oidc",
    "environment": "production",
    "changeId": "ia225"
  }
}
EOF
