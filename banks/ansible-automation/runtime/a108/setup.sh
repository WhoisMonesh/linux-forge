#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_kibana.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a108)
- name: deprecated_pkg
  ansible.builtin.service:
    name: kibana
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
