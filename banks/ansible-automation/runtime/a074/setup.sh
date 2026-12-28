#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/user_mgmt.yml
---
# Production YAML configuration (vault-vars-config-for-role-u | ansible-automation/a074)
---
LEGACY_DRIFT_A074
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
