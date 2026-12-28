#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/grpc.json
{
  "clientId": "LEGACY_DRIFT_IA231",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-grpc-oidc",
    "environment": "production",
    "changeId": "ia231"
  }
}
EOF
