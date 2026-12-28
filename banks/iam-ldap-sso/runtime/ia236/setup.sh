#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/iam.json
{
  "clientId": "LEGACY_DRIFT_IA236",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-iam-oidc",
    "environment": "production",
    "changeId": "ia236"
  }
}
EOF
