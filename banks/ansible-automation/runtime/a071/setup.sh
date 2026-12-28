#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/ufw_policy.yml
---
# Production YAML configuration (vault-vars-config-for-role-u | ansible-automation/a071)
---
LEGACY_DRIFT_A071
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
