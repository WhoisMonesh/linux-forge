```bash
mkdir -p /opt/ansible/inventories/us-west
cat <<'EOF' > /opt/ansible/inventories/us-west/hosts.ini
[us-west_web]
us-west-web-01 ansible_host=10.10.1.10
us-west-web-02 ansible_host=10.10.1.11

[us-west_db]
us-west-db-01 ansible_host=10.10.2.10
EOF
```
