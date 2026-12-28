#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/lvm_storage.yml
---
# Production YAML configuration (vault-vars-config-for-role-l | ansible-automation/a083)
---
LEGACY_DRIFT_A083
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
