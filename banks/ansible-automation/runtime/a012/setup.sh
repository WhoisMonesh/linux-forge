#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/us-west
cat <<'EOF' > /opt/ansible/inventories/us-west/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a012)
# Track: ansible-automation | Environment: production
unassigned_inv_group
us-west-web-01 ansible_host=10.10.1.10
us-west-web-02 ansible_host=10.10.1.11

[us-west_db]
us-west-db-01 ansible_host=10.10.2.10
# End of managed configuration (a012)
EOF
