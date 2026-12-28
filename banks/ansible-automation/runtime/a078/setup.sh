#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/backup_s3.yml
---
# Production YAML configuration (vault-vars-config-for-role-b | ansible-automation/a078)
---
LEGACY_DRIFT_A078
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
