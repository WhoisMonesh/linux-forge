#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/backup-db.yml
---
# Ansible Automation YAML (ansible-automated-db-backup- | a056)
---
- name: Automated DB Backup Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute backup-db
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A056"
EOF
