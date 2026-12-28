#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_nginx.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a088)
---
- name: LEGACY_DRIFT_A088
  ansible.builtin.service:
    name: nginx
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
