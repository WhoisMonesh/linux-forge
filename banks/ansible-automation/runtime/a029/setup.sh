#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-docker.yml
---
# Ansible Automation YAML (ansible-install-docker-engin | a029)
---
- name: Install Docker Engine Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-docker
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A029"
EOF
