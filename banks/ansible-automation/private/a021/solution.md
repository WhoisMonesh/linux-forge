```bash
mkdir -p /opt/ansible/inventories/edge-sin
cat <<'EOF' > /opt/ansible/inventories/edge-sin/hosts.ini
[edge-sin_web]
edge-sin-web-01 ansible_host=10.10.1.10
edge-sin-web-02 ansible_host=10.10.1.11

[edge-sin_db]
edge-sin-db-01 ansible_host=10.10.2.10
EOF
```
