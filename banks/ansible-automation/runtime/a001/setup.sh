#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/dev
cat <<'EOF' > /opt/ansible/inventories/dev/hosts.ini
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production configuration: hosts.ini (build-ansible-inventory-for- | a001)
# Track: ansible-automation | Environment: production
dev_web_old
dev-web-01 ansible_host=10.42.{{.octet}}.10
dev-web-02 ansible_host=10.42.{{.octet}}.11

[dev_db]
dev-db-01 ansible_host=10.10.2.10
# End of managed configuration (a001)
EOF
