#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/sandbox
cat <<'EOF' > /opt/ansible/inventories/sandbox/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a008)
# Track: ansible-automation | Environment: production
legacy_group_a008
sandbox-web-01 ansible_host=10.10.1.10
sandbox-web-02 ansible_host=10.10.1.11

[sandbox_db]
sandbox-db-01 ansible_host=10.10.2.10
# End of managed configuration (a008)
EOF
