#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/edge-mum
cat <<'EOF' > /opt/ansible/inventories/edge-mum/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a019)
# Track: ansible-automation | Environment: production
unassigned_inv_group
edge-mum-web-01 ansible_host=10.10.1.10
edge-mum-web-02 ansible_host=10.10.1.11

[edge-mum_db]
edge-mum-db-01 ansible_host=10.10.2.10
# End of managed configuration (a019)
EOF
