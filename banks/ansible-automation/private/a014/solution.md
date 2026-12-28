```bash
mkdir -p /opt/ansible/inventories/eu-west
cat <<'EOF' > /opt/ansible/inventories/eu-west/hosts.ini
[eu-west_web]
eu-west-web-01 ansible_host=10.10.1.10
eu-west-web-02 ansible_host=10.10.1.11

[eu-west_db]
eu-west-db-01 ansible_host=10.10.2.10
EOF
```
