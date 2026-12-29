#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/batch.json
{
  "clientId": "cn=old_entry",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-batch-oidc",
    "environment": "production",
    "changeId": "ia196"
  }
}
EOF
