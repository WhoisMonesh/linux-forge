#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/uat
cat <<'EOF' > /opt/ansible/inventories/uat/hosts.ini
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production configuration: hosts.ini (build-ansible-inventory-for- | a004)
# Track: ansible-automation | Environment: production
uat_web_old
uat-web-01 ansible_host=10.42.{{.octet}}.10
uat-web-02 ansible_host=10.42.{{.octet}}.11

[uat_db]
uat-db-01 ansible_host=10.10.2.10
# End of managed configuration (a004)
EOF
