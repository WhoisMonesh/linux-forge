#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/edge-sao
cat <<'EOF' > /opt/ansible/inventories/edge-sao/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a024)
# Track: ansible-automation | Environment: production
unassigned_inv_group
edge-sao-web-01 ansible_host=10.10.1.10
edge-sao-web-02 ansible_host=10.10.1.11

[edge-sao_db]
edge-sao-db-01 ansible_host=10.10.2.10
# End of managed configuration (a024)
EOF
