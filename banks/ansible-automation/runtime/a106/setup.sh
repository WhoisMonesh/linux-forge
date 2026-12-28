#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_kafka.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a106)
---
- name: LEGACY_DRIFT_A106
  ansible.builtin.service:
    name: kafka
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
