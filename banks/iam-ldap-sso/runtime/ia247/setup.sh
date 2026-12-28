#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/mesh.json
{
  "clientId": "LEGACY_DRIFT_IA247",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-mesh-oidc",
    "environment": "production",
    "changeId": "ia247"
  }
}
EOF
