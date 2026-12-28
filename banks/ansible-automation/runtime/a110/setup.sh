#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_consul.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a110)
---
- name: LEGACY_DRIFT_A110
  ansible.builtin.service:
    name: consul
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
