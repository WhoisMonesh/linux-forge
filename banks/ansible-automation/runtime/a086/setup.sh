#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/k3s_server.yml
---
# Production YAML configuration (vault-vars-config-for-role-k | ansible-automation/a086)
---
LEGACY_DRIFT_A086
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
