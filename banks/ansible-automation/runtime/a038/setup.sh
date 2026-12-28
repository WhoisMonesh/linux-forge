#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-certbot.yml
---
# Ansible Automation YAML (ansible-automate-LEGACY_DRIFT_A038-tls | a038)
---
- name: Automate Certbot TLS Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-certbot
      ansible.builtin.debug:
        msg: "Applying certbot"
EOF
