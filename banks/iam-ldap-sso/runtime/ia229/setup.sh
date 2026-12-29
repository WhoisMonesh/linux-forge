#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/git.json
{
  "clientId": "cn=old_entry",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-git-oidc",
    "environment": "production",
    "changeId": "ia229"
  }
}
EOF
