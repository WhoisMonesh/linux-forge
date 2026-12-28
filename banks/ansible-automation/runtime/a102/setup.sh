#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/reload_ufw.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a102)
---
- name: LEGACY_DRIFT_A102
  ansible.builtin.service:
    name: ufw
    state: reloaded
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
