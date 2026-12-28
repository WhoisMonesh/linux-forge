#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-ntp.yml
---
# Ansible Automation YAML (ansible-configure-ntp-time-s | a046)
---
- name: Configure NTP Time Sync Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-ntp
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A046"
EOF
