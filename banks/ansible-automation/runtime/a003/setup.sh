#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/stage
cat <<'EOF' > /opt/ansible/inventories/stage/hosts.ini
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production configuration: hosts.ini (build-ansible-inventory-for- | a003)
# Track: ansible-automation | Environment: production
stage_web_old
stage-web-01 ansible_host=10.42.{{.octet}}.10
stage-web-02 ansible_host=10.42.{{.octet}}.11

[stage_db]
stage-db-01 ansible_host=10.10.2.10
# End of managed configuration (a003)
EOF
