#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/git.json
{
  "clientId": "LEGACY_DRIFT_IA229",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-git-oidc",
    "environment": "production",
    "changeId": "ia229"
  }
}
EOF
