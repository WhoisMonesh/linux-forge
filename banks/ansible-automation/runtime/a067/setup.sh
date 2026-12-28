#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/prom_scrape.yml
---
# Production YAML configuration (vault-vars-config-for-role-p | ansible-automation/a067)
---
LEGACY_DRIFT_A067
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
