#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cdn.json
{
  "clientId": "LEGACY_DRIFT_IA204",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-cdn-oidc",
    "environment": "production",
    "changeId": "ia204"
  }
}
EOF
