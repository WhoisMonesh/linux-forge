#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/blue_green.yml
---
# Production YAML configuration (vault-vars-config-for-role-b | ansible-automation/a085)
---
LEGACY_DRIFT_A085
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
