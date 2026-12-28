```bash
mkdir -p /opt/ansible/inventories/uat
cat <<'EOF' > /opt/ansible/inventories/uat/hosts.ini
[uat_web]
uat-web-01 ansible_host=10.10.1.10
uat-web-02 ansible_host=10.10.1.11

[uat_db]
uat-db-01 ansible_host=10.10.2.10
EOF
```
