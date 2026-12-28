#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-htop.yml
---
# Ansible Automation YAML (ansible-install-LEGACY_DRIFT_A040-diagnos | a040)
---
- name: Install Htop Diagnostics Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-htop
      ansible.builtin.debug:
        msg: "Applying htop"
EOF
