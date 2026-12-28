#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cert.json
{
  "clientId": "LEGACY_DRIFT_IA205",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-cert-oidc",
    "environment": "production",
    "changeId": "ia205"
  }
}
EOF
