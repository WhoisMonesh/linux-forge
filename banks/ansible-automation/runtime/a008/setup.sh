#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/sandbox
cat <<'EOF' > /opt/ansible/inventories/sandbox/hosts.ini
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production configuration: hosts.ini (build-ansible-inventory-for- | a008)
# Track: ansible-automation | Environment: production
sandbox_web_old
sandbox-web-01 ansible_host=10.42.{{.octet}}.10
sandbox-web-02 ansible_host=10.42.{{.octet}}.11

[sandbox_db]
sandbox-db-01 ansible_host=10.10.2.10
# End of managed configuration (a008)
EOF
