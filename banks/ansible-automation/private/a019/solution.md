```bash
mkdir -p /opt/ansible/inventories/edge-mum
cat <<'EOF' > /opt/ansible/inventories/edge-mum/hosts.ini
[edge-mum_web]
edge-mum-web-01 ansible_host=10.10.1.10
edge-mum-web-02 ansible_host=10.10.1.11

[edge-mum_db]
edge-mum-db-01 ansible_host=10.10.2.10
EOF
```
