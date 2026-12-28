#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_sshd.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a090)
---
- name: LEGACY_DRIFT_A090
  ansible.builtin.service:
    name: sshd
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
