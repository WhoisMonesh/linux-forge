#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/exp.json
{
  "clientId": "LEGACY_DRIFT_IA220",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-exp-oidc",
    "environment": "production",
    "changeId": "ia220"
  }
}
EOF
