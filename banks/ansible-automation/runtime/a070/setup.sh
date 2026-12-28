#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/ssh_hardening.yml
---
# Production YAML configuration (vault-vars-config-for-role-s | ansible-automation/a070)
---
LEGACY_DRIFT_A070
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
