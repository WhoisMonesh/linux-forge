#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/edge-lon
cat <<'EOF' > /opt/ansible/inventories/edge-lon/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a017)
# Track: ansible-automation | Environment: production
unassigned_inv_group
edge-lon-web-01 ansible_host=10.10.1.10
edge-lon-web-02 ansible_host=10.10.1.11

[edge-lon_db]
edge-lon-db-01 ansible_host=10.10.2.10
# End of managed configuration (a017)
EOF
