#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/eu-west
cat <<'EOF' > /opt/ansible/inventories/eu-west/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a014)
# Track: ansible-automation | Environment: production
unassigned_inv_group
eu-west-web-01 ansible_host=10.10.1.10
eu-west-web-02 ansible_host=10.10.1.11

[eu-west_db]
eu-west-db-01 ansible_host=10.10.2.10
# End of managed configuration (a014)
EOF
