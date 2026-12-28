#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_postgresql.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a092)
---
- name: LEGACY_DRIFT_A092
  ansible.builtin.service:
    name: postgresql
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
