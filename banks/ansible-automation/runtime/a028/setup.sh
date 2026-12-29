#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-nginx.yml
---
# Ansible Automation YAML (ansible-install-start-deprecated_pkg- | a028)
- name: Install & Start Nginx Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-nginx
      ansible.builtin.debug:
        msg: "Applying nginx"
EOF
