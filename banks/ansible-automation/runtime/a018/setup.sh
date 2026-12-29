#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/edge-nyc
cat <<'EOF' > /opt/ansible/inventories/edge-nyc/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a018)
# Track: ansible-automation | Environment: production
unassigned_inv_group
edge-nyc-web-01 ansible_host=10.10.1.10
edge-nyc-web-02 ansible_host=10.10.1.11

[edge-nyc_db]
edge-nyc-db-01 ansible_host=10.10.2.10
# End of managed configuration (a018)
EOF
