#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/reload_nginx.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a089)
---
- name: LEGACY_DRIFT_A089
  ansible.builtin.service:
    name: nginx
    state: reloaded
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
