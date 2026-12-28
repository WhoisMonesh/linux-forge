#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-jq.yml
---
# Ansible Automation YAML (ansible-install-LEGACY_DRIFT_A042-json-cli- | a042)
---
- name: Install JQ JSON CLI Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-jq
      ansible.builtin.debug:
        msg: "Applying jq"
EOF
