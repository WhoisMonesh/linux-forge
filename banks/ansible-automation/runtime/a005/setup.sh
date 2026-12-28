#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/preprod
cat <<'EOF' > /opt/ansible/inventories/preprod/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a005)
# Track: ansible-automation | Environment: production
legacy_group_a005
preprod-web-01 ansible_host=10.10.1.10
preprod-web-02 ansible_host=10.10.1.11

[preprod_db]
preprod-db-01 ansible_host=10.10.2.10
# End of managed configuration (a005)
EOF
