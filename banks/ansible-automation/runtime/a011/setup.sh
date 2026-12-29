#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/us-east
cat <<'EOF' > /opt/ansible/inventories/us-east/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a011)
# Track: ansible-automation | Environment: production
unassigned_inv_group
us-east-web-01 ansible_host=10.10.1.10
us-east-web-02 ansible_host=10.10.1.11

[us-east_db]
us-east-db-01 ansible_host=10.10.2.10
# End of managed configuration (a011)
EOF
