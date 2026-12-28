#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/dns.json
{
  "clientId": "LEGACY_DRIFT_IA215",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-dns-oidc",
    "environment": "production",
    "changeId": "ia215"
  }
}
EOF
