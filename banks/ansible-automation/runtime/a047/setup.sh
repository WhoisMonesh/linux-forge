#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-logrotate.yml
---
# Ansible Automation YAML (ansible-deploy-LEGACY_DRIFT_A047-pol | a047)
---
- name: Deploy Logrotate Policy Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-logrotate
      ansible.builtin.debug:
        msg: "Applying logrotate"
EOF
