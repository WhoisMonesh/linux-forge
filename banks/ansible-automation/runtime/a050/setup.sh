#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-sudoers.yml
---
# Ansible Automation YAML (ansible-manage-drop-in-sudoe | a050)
---
- name: Manage Drop-in Sudoers Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-sudoers
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A050"
EOF
