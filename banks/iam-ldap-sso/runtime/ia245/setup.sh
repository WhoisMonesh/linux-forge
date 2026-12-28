#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/mail.json
{
  "clientId": "LEGACY_DRIFT_IA245",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-mail-oidc",
    "environment": "production",
    "changeId": "ia245"
  }
}
EOF
