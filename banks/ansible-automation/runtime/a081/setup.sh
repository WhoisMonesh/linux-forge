#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/hosts_sync.yml
---
# Production YAML configuration (vault-vars-config-for-role-h | ansible-automation/a081)
---
LEGACY_DRIFT_A081
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
