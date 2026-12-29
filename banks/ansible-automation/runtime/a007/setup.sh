#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/dr
cat <<'EOF' > /opt/ansible/inventories/dr/hosts.ini
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production configuration: hosts.ini (build-ansible-inventory-for- | a007)
# Track: ansible-automation | Environment: production
dr_web_old
dr-web-01 ansible_host=10.42.{{.octet}}.10
dr-web-02 ansible_host=10.42.{{.octet}}.11

[dr_db]
dr-db-01 ansible_host=10.10.2.10
# End of managed configuration (a007)
EOF
