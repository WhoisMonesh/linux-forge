#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-cron.yml
---
# Ansible Automation YAML (ansible-manage-production-cr | a049)
---
- name: Manage Production Crontab Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-LEGACY_DRIFT_A049
      ansible.builtin.debug:
        msg: "Applying cron"
EOF
