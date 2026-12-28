```bash
mkdir -p /opt/ansible/inventories/edge-ord
cat <<'EOF' > /opt/ansible/inventories/edge-ord/hosts.ini
[edge-ord_web]
edge-ord-web-01 ansible_host=10.10.1.10
edge-ord-web-02 ansible_host=10.10.1.11

[edge-ord_db]
edge-ord-db-01 ansible_host=10.10.2.10
EOF
```
