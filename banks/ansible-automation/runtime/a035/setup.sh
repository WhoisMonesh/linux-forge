#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-loki.yml
---
# Ansible Automation YAML (ansible-deploy-LEGACY_DRIFT_A035-log-aggr | a035)
---
- name: Deploy Loki Log Aggregator Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-loki
      ansible.builtin.debug:
        msg: "Applying loki"
EOF
