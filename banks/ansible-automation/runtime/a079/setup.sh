#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/logrotate_app.yml
---
# Production YAML configuration (vault-vars-config-for-role-l | ansible-automation/a079)
---
LEGACY_DRIFT_A079
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
