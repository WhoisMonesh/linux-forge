#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-prom.yml
---
# Ansible Automation YAML (ansible-deploy-deprecated_pkg-se | a033)
- name: Deploy Prometheus Server Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-prom
      ansible.builtin.debug:
        msg: "Applying prometheus"
EOF
