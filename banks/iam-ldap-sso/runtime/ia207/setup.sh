#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/ci.json
{
  "clientId": "LEGACY_DRIFT_IA207",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-ci-oidc",
    "environment": "production",
    "changeId": "ia207"
  }
}
EOF
