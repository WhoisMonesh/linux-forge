#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-fstab.yml
---
# Ansible Automation YAML (ansible-format-LEGACY_DRIFT_A052-data-vo | a052)
---
- name: Format & Mount Data Volume Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-fstab
      ansible.builtin.debug:
        msg: "Applying mount"
EOF
