#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/stage
cat <<'EOF' > /opt/ansible/inventories/stage/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a003)
# Track: ansible-automation | Environment: production
legacy_group_a003
stage-web-01 ansible_host=10.10.1.10
stage-web-02 ansible_host=10.10.1.11

[stage_db]
stage-db-01 ansible_host=10.10.2.10
# End of managed configuration (a003)
EOF
