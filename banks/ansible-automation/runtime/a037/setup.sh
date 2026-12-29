#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-ufw.yml
---
# Ansible Automation YAML (ansible-configure-deprecated_pkg-firewa | a037)
- name: Configure UFW Firewall Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-ufw
      ansible.builtin.debug:
        msg: "Applying ufw"
EOF
