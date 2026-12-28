#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/deploy-tls.yml
---
# Ansible Automation YAML (ansible-deploy-tls-cert-key- | a055)
---
- name: Deploy TLS Cert & Key Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute deploy-tls
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A055"
EOF
