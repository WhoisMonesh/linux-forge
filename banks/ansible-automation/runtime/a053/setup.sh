#!/usr/bin/env bash
mkdir -p /opt/ansible/playbooks
cat <<'EOF' > /opt/ansible/playbooks/configure-lvm.yml
---
# Ansible Automation YAML (ansible-provision-lvm-volume | a053)
---
- name: Provision LVM Volume Playbook
  hosts: all
  become: true
  tasks:
    - name: Execute configure-lvm
      ansible.builtin.debug:
        msg: "Applying LEGACY_DRIFT_A053"
EOF
