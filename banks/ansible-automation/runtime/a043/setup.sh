#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/harden-ssh.yml
---
# Ansible Automation YAML (ansible-harden-openssh-playb | a043)
---
- name: Harden OpenSSH Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute harden-ssh
      ansible.builtin.debug:
        msg: "Applying PermitRootLogin yes"
EOF
