#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/deploy-webapp.yml
---
# Ansible Automation YAML (ansible-zero-downtime-webapp | a054)
---
- name: Zero-Downtime Webapp Deploy Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute deploy-webapp
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A054"
EOF
