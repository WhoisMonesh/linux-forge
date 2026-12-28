#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/disable-ipv6.yml
---
# Ansible Automation YAML (ansible-disable-ipv6-kernel- | a058)
---
- name: Disable IPv6 Kernel Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute disable-ipv6
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A058"
EOF
