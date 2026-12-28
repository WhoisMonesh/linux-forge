```bash
mkdir -p /opt/ansible/inventories/ap-east
cat <<'EOF' > /opt/ansible/inventories/ap-east/hosts.ini
[ap-east_web]
ap-east-web-01 ansible_host=10.10.1.10
ap-east-web-02 ansible_host=10.10.1.11

[ap-east_db]
ap-east-db-01 ansible_host=10.10.2.10
EOF
```
