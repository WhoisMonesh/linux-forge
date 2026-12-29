#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/edge-fra
cat <<'EOF' > /opt/ansible/inventories/edge-fra/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a020)
# Track: ansible-automation | Environment: production
unassigned_inv_group
edge-fra-web-01 ansible_host=10.10.1.10
edge-fra-web-02 ansible_host=10.10.1.11

[edge-fra_db]
edge-fra-db-01 ansible_host=10.10.2.10
# End of managed configuration (a020)
EOF
