#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/cron_jobs.yml
---
# Production YAML configuration (vault-vars-config-for-role-c | ansible-automation/a076)
---
LEGACY_DRIFT_A076
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
