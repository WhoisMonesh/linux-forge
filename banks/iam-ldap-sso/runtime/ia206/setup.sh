#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/chat.json
{
  "clientId": "LEGACY_DRIFT_IA206",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-chat-oidc",
    "environment": "production",
    "changeId": "ia206"
  }
}
EOF
