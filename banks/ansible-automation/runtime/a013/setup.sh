#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/eu-central
cat <<'EOF' > /opt/ansible/inventories/eu-central/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a013)
# Track: ansible-automation | Environment: production
unassigned_inv_group
eu-central-web-01 ansible_host=10.10.1.10
eu-central-web-02 ansible_host=10.10.1.11

[eu-central_db]
eu-central-db-01 ansible_host=10.10.2.10
# End of managed configuration (a013)
EOF
