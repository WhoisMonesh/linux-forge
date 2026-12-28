#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/sysctl_tuning.yml
---
# Production YAML configuration (vault-vars-config-for-role-s | ansible-automation/a073)
---
LEGACY_DRIFT_A073
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
