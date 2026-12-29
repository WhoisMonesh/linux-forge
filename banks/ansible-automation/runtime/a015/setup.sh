#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/ap-south
cat <<'EOF' > /opt/ansible/inventories/ap-south/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a015)
# Track: ansible-automation | Environment: production
unassigned_inv_group
ap-south-web-01 ansible_host=10.10.1.10
ap-south-web-02 ansible_host=10.10.1.11

[ap-south_db]
ap-south-db-01 ansible_host=10.10.2.10
# End of managed configuration (a015)
EOF
