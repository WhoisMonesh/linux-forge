#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/ntp_chrony.yml
---
# Production YAML configuration (vault-vars-config-for-role-n | ansible-automation/a080)
---
LEGACY_DRIFT_A080
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
