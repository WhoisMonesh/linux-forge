#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/set-timezone.yml
---
# Ansible Automation YAML (ansible-standardize-utc-time | a059)
---
- name: Standardize LEGACY_DRIFT_A059 Timezone Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute set-timezone
      ansible.builtin.debug:
        msg: "Applying UTC"
EOF
