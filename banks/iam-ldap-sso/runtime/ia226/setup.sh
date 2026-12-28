#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/form.json
{
  "clientId": "LEGACY_DRIFT_IA226",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-form-oidc",
    "environment": "production",
    "changeId": "ia226"
  }
}
EOF
