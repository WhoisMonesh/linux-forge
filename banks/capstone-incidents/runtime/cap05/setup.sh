#!/usr/bin/env bash
mkdir -p /opt/ansible
cat <<'EOF' > /opt/ansible/ansible.cfg
[defaults]
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
inventory = /opt/ansible/hosts.ini
host_key_checking = True
retry_files_enabled = False
EOF
cat <<'EOF' > /opt/ansible/hosts.ini
web_tier_old
web-01 ansible_host=10.20.1.10
web-02 ansible_host=10.20.1.11
EOF
cat <<'EOF' > /opt/ansible/site.yml
---
- name: Configure web tier
  hosts: web_tier
  become: true
  tasks:
    - name: Ensure package present
      ansible.builtin.debug:
        msg: "Applying deprecated_pkg"
EOF
