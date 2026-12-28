```bash
mkdir -p /opt/ansible/inventories/dr
cat <<'EOF' > /opt/ansible/inventories/dr/hosts.ini
[dr_web]
dr-web-01 ansible_host=10.10.1.10
dr-web-02 ansible_host=10.10.1.11

[dr_db]
dr-db-01 ansible_host=10.10.2.10
EOF
```
