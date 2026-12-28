#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/swap_setup.yml
---
# Production YAML configuration (vault-vars-config-for-role-s | ansible-automation/a082)
---
LEGACY_DRIFT_A082
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
