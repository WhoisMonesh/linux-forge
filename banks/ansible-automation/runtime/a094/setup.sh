#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/restart_docker.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a094)
---
- name: LEGACY_DRIFT_A094
  ansible.builtin.service:
    name: docker
    state: restarted
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
