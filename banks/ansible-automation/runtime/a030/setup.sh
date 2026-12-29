#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-postgres.yml
---
# Ansible Automation YAML (ansible-deploy-deprecated_pkg-se | a030)
- name: Deploy PostgreSQL Server Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-postgres
      ansible.builtin.debug:
        msg: "Applying postgresql"
EOF
