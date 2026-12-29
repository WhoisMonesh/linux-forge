#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/perf
cat <<'EOF' > /opt/ansible/inventories/perf/hosts.ini
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# Production configuration: hosts.ini (build-ansible-inventory-for- | a009)
# Track: ansible-automation | Environment: production
perf_web_old
perf-web-01 ansible_host=10.42.{{.octet}}.10
perf-web-02 ansible_host=10.42.{{.octet}}.11

[perf_db]
perf-db-01 ansible_host=10.10.2.10
# End of managed configuration (a009)
EOF
