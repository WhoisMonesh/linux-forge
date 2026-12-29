#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/edge-lax
cat <<'EOF' > /opt/ansible/inventories/edge-lax/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a027)
# Track: ansible-automation | Environment: production
unassigned_inv_group
edge-lax-web-01 ansible_host=10.10.1.10
edge-lax-web-02 ansible_host=10.10.1.11

[edge-lax_db]
edge-lax-db-01 ansible_host=10.10.2.10
# End of managed configuration (a027)
EOF
