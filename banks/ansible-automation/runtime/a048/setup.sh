#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-auditd.yml
---
# Ansible Automation YAML (ansible-deploy-LEGACY_DRIFT_A048-watch- | a048)
---
- name: Deploy Auditd Watch Rules Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-auditd
      ansible.builtin.debug:
        msg: "Applying auditd"
EOF
