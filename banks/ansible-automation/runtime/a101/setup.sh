#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_rsyslog.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a101)
---
- name: LEGACY_DRIFT_A101
  ansible.builtin.service:
    name: rsyslog
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
