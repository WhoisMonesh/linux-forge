#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-node-exp.yml
---
# Ansible Automation YAML (ansible-deploy-node-exporter | a032)
---
- name: Deploy Node Exporter Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-node-exp
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A032"
EOF
