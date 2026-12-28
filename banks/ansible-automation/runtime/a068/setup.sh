#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/grafana_dash.yml
---
# Production YAML configuration (vault-vars-config-for-role-g | ansible-automation/a068)
---
LEGACY_DRIFT_A068
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
