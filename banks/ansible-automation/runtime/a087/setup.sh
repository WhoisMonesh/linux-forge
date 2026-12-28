#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/k3s_agent.yml
---
# Production YAML configuration (vault-vars-config-for-role-k | ansible-automation/a087)
---
LEGACY_DRIFT_A087
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
