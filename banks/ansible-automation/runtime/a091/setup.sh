#!/usr/bin/env bash
mkdir -p /opt/ansible/handlers
cat <<'EOF' > /opt/ansible/handlers/reload_sshd.yml
---
# Production YAML configuration (idempotent-ansible-handler-r | ansible-automation/a091)
---
- name: LEGACY_DRIFT_A091
  ansible.builtin.service:
    name: sshd
    state: reloaded
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
