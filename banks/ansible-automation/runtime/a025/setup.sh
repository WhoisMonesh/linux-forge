#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/edge-yyz
cat <<'EOF' > /opt/ansible/inventories/edge-yyz/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a025)
# Track: ansible-automation | Environment: production
unassigned_inv_group
edge-yyz-web-01 ansible_host=10.10.1.10
edge-yyz-web-02 ansible_host=10.10.1.11

[edge-yyz_db]
edge-yyz-db-01 ansible_host=10.10.2.10
# End of managed configuration (a025)
EOF
