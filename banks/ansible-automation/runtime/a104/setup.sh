#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_haproxy.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a104)
---
- name: LEGACY_DRIFT_A104
  ansible.builtin.service:
    name: haproxy
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
