#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-ufw.yml
---
# Ansible Automation YAML (ansible-configure-LEGACY_DRIFT_A037-firewa | a037)
---
- name: Configure UFW Firewall Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-ufw
      ansible.builtin.debug:
        msg: "Applying ufw"
EOF
