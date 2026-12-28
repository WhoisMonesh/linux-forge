#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/cart.json
{
  "clientId": "LEGACY_DRIFT_IA203",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-cart-oidc",
    "environment": "production",
    "changeId": "ia203"
  }
}
EOF
