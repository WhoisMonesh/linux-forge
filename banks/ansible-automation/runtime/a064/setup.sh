#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/redis_cluster.yml
---
# Production YAML configuration (vault-vars-config-for-role-r | ansible-automation/a064)
---
LEGACY_DRIFT_A064
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
