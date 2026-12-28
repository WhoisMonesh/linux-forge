#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/create-deploy-user.yml
---
# Ansible Automation YAML (ansible-onboard-deploy-user- | a045)
---
- name: Onboard Deploy User Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute create-deploy-user
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A045"
EOF
