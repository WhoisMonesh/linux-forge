#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/edge-syd
cat <<'EOF' > /opt/ansible/inventories/edge-syd/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a023)
# Track: ansible-automation | Environment: production
unassigned_inv_group
edge-syd-web-01 ansible_host=10.10.1.10
edge-syd-web-02 ansible_host=10.10.1.11

[edge-syd_db]
edge-syd-db-01 ansible_host=10.10.2.10
# End of managed configuration (a023)
EOF
