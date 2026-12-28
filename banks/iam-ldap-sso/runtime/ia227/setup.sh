#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/fw.json
{
  "clientId": "LEGACY_DRIFT_IA227",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-fw-oidc",
    "environment": "production",
    "changeId": "ia227"
  }
}
EOF
