#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-hosts.yml
---
# Ansible Automation YAML (ansible-sync-etc-hosts-entri | a051)
---
- name: Sync LEGACY_DRIFT_A051 Entries Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-hosts
      ansible.builtin.debug:
        msg: "Applying /etc/hosts"
EOF
