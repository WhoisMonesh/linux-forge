#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_prometheus.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a096)
---
- name: LEGACY_DRIFT_A096
  ansible.builtin.service:
    name: prometheus
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
