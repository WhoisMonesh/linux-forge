#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_loki.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a098)
---
- name: LEGACY_DRIFT_A098
  ansible.builtin.service:
    name: loki
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
