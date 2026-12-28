#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-postgres.yml
---
# Ansible Automation YAML (ansible-deploy-LEGACY_DRIFT_A030-se | a030)
---
- name: Deploy PostgreSQL Server Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-postgres
      ansible.builtin.debug:
        msg: "Applying postgresql"
EOF
