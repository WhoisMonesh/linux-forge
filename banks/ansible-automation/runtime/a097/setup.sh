#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_grafana.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a097)
---
- name: LEGACY_DRIFT_A097
  ansible.builtin.service:
    name: grafana
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
