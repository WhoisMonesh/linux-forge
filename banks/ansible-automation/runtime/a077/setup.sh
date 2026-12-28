#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/tls_certbot.yml
---
# Production YAML configuration (vault-vars-config-for-role-t | ansible-automation/a077)
---
LEGACY_DRIFT_A077
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
