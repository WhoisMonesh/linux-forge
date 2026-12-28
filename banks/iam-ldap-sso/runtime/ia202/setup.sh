#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/calc.json
{
  "clientId": "LEGACY_DRIFT_IA202",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-calc-oidc",
    "environment": "production",
    "changeId": "ia202"
  }
}
EOF
