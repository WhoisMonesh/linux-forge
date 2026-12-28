#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/meta.json
{
  "clientId": "LEGACY_DRIFT_IA248",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-meta-oidc",
    "environment": "production",
    "changeId": "ia248"
  }
}
EOF
