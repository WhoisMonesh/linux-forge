#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/nginx_vhost.yml
---
# Production YAML configuration (vault-vars-config-for-role-n | ansible-automation/a061)
---
LEGACY_DRIFT_A061
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
