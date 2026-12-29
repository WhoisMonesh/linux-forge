#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/alert.json
{
  "clientId": "cn=old_entry",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-alert-oidc",
    "environment": "production",
    "changeId": "ia189"
  }
}
EOF
