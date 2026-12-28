#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-prom.yml
---
# Ansible Automation YAML (ansible-deploy-LEGACY_DRIFT_A033-se | a033)
---
- name: Deploy Prometheus Server Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-prom
      ansible.builtin.debug:
        msg: "Applying prometheus"
EOF
