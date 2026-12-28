#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/auditd_cis.yml
---
# Production YAML configuration (vault-vars-config-for-role-a | ansible-automation/a072)
---
LEGACY_DRIFT_A072
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
