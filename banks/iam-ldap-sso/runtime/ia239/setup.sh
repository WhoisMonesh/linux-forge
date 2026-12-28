#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/ing.json
{
  "clientId": "LEGACY_DRIFT_IA239",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-ing-oidc",
    "environment": "production",
    "changeId": "ia239"
  }
}
EOF
