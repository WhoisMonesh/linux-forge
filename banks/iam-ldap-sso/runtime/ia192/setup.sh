#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/arch.json
{
  "clientId": "LEGACY_DRIFT_IA192",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-arch-oidc",
    "environment": "production",
    "changeId": "ia192"
  }
}
EOF
