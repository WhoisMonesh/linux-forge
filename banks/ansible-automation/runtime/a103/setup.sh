#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/reload_systemd.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a103)
---
- name: LEGACY_DRIFT_A103
  ansible.builtin.service:
    name: systemd
    state: reloaded
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
