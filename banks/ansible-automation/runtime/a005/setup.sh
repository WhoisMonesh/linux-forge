#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/preprod
cat <<'EOF' > /opt/ansible/inventories/preprod/hosts.ini
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production configuration: hosts.ini (build-ansible-inventory-for- | a005)
# Track: ansible-automation | Environment: production
preprod_web_old
preprod-web-01 ansible_host=10.42.{{.octet}}.10
preprod-web-02 ansible_host=10.42.{{.octet}}.11

[preprod_db]
preprod-db-01 ansible_host=10.10.2.10
# End of managed configuration (a005)
EOF
