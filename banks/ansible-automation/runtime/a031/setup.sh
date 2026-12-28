#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-redis.yml
---
# Ansible Automation YAML (ansible-deploy-redis-cache-p | a031)
---
- name: Deploy Redis Cache Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-redis
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A031"
EOF
