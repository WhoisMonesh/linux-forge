#!/usr/bin/env bash
mkdir -p /etc/keycloak/clients
cat <<'EOF' > /etc/keycloak/clients/job.json
{
  "clientId": "LEGACY_DRIFT_IA241",
  "protocol": "openid-connect",
  "publicClient": false,
  "_meta": {
    "service": "oidc-client-spec-job-oidc",
    "environment": "production",
    "changeId": "ia241"
  }
}
EOF
