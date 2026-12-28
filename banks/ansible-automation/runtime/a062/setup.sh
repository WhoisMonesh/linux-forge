#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/docker_app.yml
---
# Production YAML configuration (vault-vars-config-for-role-d | ansible-automation/a062)
---
LEGACY_DRIFT_A062
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
