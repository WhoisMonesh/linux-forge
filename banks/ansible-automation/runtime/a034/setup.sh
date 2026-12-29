#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-grafana.yml
---
# Ansible Automation YAML (ansible-deploy-deprecated_pkg-dashb | a034)
- name: Deploy Grafana Dashboard Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-grafana
      ansible.builtin.debug:
        msg: "Applying grafana"
EOF
