#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/install-tmux.yml
---
# Ansible Automation YAML (ansible-install-LEGACY_DRIFT_A041-multipl | a041)
---
- name: Install Tmux Multiplexer Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute install-tmux
      ansible.builtin.debug:
        msg: "Applying tmux"
EOF
