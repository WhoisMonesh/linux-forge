#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_elasticsearch.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a107)
---
- name: LEGACY_DRIFT_A107
  ansible.builtin.service:
    name: elasticsearch
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
