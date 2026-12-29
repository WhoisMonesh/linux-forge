#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cms.json
{
  "clientId": "cn=old_entry",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-cms-oidc",
    "environment": "production",
    "changeId": "ia209"
  }
}
EOF
