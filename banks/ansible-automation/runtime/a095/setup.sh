#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_fail2ban.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a095)
- name: deprecated_pkg
  ansible.builtin.service:
    name: fail2ban
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
