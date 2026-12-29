#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/edge-sin
cat <<'EOF' > /opt/ansible/inventories/edge-sin/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a021)
# Track: ansible-automation | Environment: production
unassigned_inv_group
edge-sin-web-01 ansible_host=10.10.1.10
edge-sin-web-02 ansible_host=10.10.1.11

[edge-sin_db]
edge-sin-db-01 ansible_host=10.10.2.10
# End of managed configuration (a021)
EOF
