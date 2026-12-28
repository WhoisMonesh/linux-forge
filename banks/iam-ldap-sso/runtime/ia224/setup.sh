#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/flag.json
{
  "clientId": "LEGACY_DRIFT_IA224",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-flag-oidc",
    "environment": "production",
    "changeId": "ia224"
  }
}
EOF
