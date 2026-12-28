#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_traefik.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a105)
---
- name: LEGACY_DRIFT_A105
  ansible.builtin.service:
    name: traefik
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
