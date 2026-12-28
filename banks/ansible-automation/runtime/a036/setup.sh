#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-fail2ban.yml
---
# Ansible Automation YAML (ansible-configure-LEGACY_DRIFT_A036-i | a036)
---
- name: Configure Fail2ban Intrusion Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-fail2ban
      ansible.builtin.debug:
        msg: "Applying fail2ban"
EOF
