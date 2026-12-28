#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_cron.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a100)
---
- name: LEGACY_DRIFT_A100
  ansible.builtin.service:
    name: cron
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
