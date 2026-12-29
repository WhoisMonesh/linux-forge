#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/edge-tok
cat <<'EOF' > /opt/ansible/inventories/edge-tok/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a022)
# Track: ansible-automation | Environment: production
unassigned_inv_group
edge-tok-web-01 ansible_host=10.10.1.10
edge-tok-web-02 ansible_host=10.10.1.11

[edge-tok_db]
edge-tok-db-01 ansible_host=10.10.2.10
# End of managed configuration (a022)
EOF
