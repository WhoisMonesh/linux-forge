#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/etl.json
{
  "clientId": "LEGACY_DRIFT_IA218",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-etl-oidc",
    "environment": "production",
    "changeId": "ia218"
  }
}
EOF
