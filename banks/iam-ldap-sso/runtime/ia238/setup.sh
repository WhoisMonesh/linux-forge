#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/img.json
{
  "clientId": "LEGACY_DRIFT_IA238",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-img-oidc",
    "environment": "production",
    "changeId": "ia238"
  }
}
EOF
