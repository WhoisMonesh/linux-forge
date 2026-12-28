#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/elk_shipper.yml
---
# Production YAML configuration (vault-vars-config-for-role-e | ansible-automation/a066)
---
LEGACY_DRIFT_A066
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
