#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_vault.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a109)
---
- name: LEGACY_DRIFT_A109
  ansible.builtin.service:
    name: vault
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
