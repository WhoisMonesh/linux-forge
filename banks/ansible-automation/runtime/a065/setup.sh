#!/usr/bin/env bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/kafka_broker.yml
---
# Production YAML configuration (vault-vars-config-for-role-k | ansible-automation/a065)
---
LEGACY_DRIFT_A065
app_env: production
enable_tls: true
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
