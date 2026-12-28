```bash
mkdir -p /opt/ansible/inventories/sandbox
cat <<'EOF' > /opt/ansible/inventories/sandbox/hosts.ini
[sandbox_web]
sandbox-web-01 ansible_host=10.10.1.10
sandbox-web-02 ansible_host=10.10.1.11

[sandbox_db]
sandbox-db-01 ansible_host=10.10.2.10
EOF
```
