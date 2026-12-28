#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/patch-os.yml
---
# Ansible Automation YAML (ansible-rolling-os-security- | a057)
---
- name: Rolling OS Security Patch Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute patch-os
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A057"
EOF
