#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/perf
cat <<'EOF' > /opt/ansible/inventories/perf/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a009)
# Track: ansible-automation | Environment: production
legacy_group_a009
perf-web-01 ansible_host=10.10.1.10
perf-web-02 ansible_host=10.10.1.11

[perf_db]
perf-db-01 ansible_host=10.10.2.10
# End of managed configuration (a009)
EOF
