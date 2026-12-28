#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/harden-sysctl.yml
---
# Ansible Automation YAML (ansible-apply-cis-LEGACY_DRIFT_A044-har | a044)
---
- name: Apply CIS Sysctl Hardening Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute harden-sysctl
      ansible.builtin.debug:
        msg: "Applying sysctl"
EOF
