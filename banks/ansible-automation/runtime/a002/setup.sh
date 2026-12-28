#!/usr/bin/env bash
mkdir -p /opt/ansible/inventories/qa
cat <<'EOF' > /opt/ansible/inventories/qa/hosts.ini
# Production configuration: hosts.ini (build-ansible-inventory-for- | a002)
# Track: ansible-automation | Environment: production
legacy_group_a002
qa-web-01 ansible_host=10.10.1.10
qa-web-02 ansible_host=10.10.1.11

[qa_db]
qa-db-01 ansible_host=10.10.2.10
# End of managed configuration (a002)
EOF
