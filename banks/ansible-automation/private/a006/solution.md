```bash
mkdir -p /opt/ansible/inventories/prod
cat <<'EOF' > /opt/ansible/inventories/prod/hosts.ini
[prod_web]
prod-web-01 ansible_host=10.10.1.10
prod-web-02 ansible_host=10.10.1.11

[prod_db]
prod-db-01 ansible_host=10.10.2.10
EOF
```
