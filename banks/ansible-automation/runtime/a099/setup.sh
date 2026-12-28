#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_auditd.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a099)
---
- name: LEGACY_DRIFT_A099
  ansible.builtin.service:
    name: auditd
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
