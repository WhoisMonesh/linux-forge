#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/geo.json
{
  "clientId": "LEGACY_DRIFT_IA228",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-geo-oidc",
    "environment": "production",
    "changeId": "ia228"
  }
}
EOF
