#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-rsync.yml
---
# Ansible Automation YAML (ansible-install-LEGACY_DRIFT_A039-sync-t | a039)
---
- name: Install Rsync Sync Tool Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-rsync
      ansible.builtin.debug:
        msg: "Applying rsync"
EOF
