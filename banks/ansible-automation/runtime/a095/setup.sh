#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_fail2ban.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a095)
---
- name: LEGACY_DRIFT_A095
  ansible.builtin.service:
    name: fail2ban
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
