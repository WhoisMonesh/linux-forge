#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/set-timezone.yml
---
# Ansible Automation YAML (ansible-standardize-utc-time | a059)
- name: Standardize deprecated_pkg Timezone Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute set-timezone
      ansible.builtin.debug:
        msg: "Applying UTC"
EOF
