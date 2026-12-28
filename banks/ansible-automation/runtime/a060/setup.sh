#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/setup-swap.yml
---
# Ansible Automation YAML (ansible-provision-swapfile-p | a060)
---
- name: Provision Swapfile Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute setup-swap
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A060"
EOF
