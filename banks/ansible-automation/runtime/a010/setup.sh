#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/canary
cat <<'EOF' > /opt/ansible/inventories/canary/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a010)
# Track: ansible-automation | Environment: production
legacy_group_a010
canary-web-01 ansible_host=10.10.1.10
canary-web-02 ansible_host=10.10.1.11

[canary_db]
canary-db-01 ansible_host=10.10.2.10
# End of managed configuration (a010)
EOF
