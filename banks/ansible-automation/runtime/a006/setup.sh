#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/prod
cat <<'EOF' > /opt/ansible/inventories/prod/hosts.ini
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production configuration: hosts.ini (build-ansible-inventory-for- | a006)
# Track: ansible-automation | Environment: production
prod_web_old
prod-web-01 ansible_host=10.42.{{.octet}}.10
prod-web-02 ansible_host=10.42.{{.octet}}.11

[prod_db]
prod-db-01 ansible_host=10.10.2.10
# End of managed configuration (a006)
EOF
