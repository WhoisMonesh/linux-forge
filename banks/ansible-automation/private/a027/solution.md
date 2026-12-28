```bash
mkdir -p /opt/ansible/inventories/edge-lax
cat <<'EOF' > /opt/ansible/inventories/edge-lax/hosts.ini
[edge-lax_web]
edge-lax-web-01 ansible_host=10.10.1.10
edge-lax-web-02 ansible_host=10.10.1.11

[edge-lax_db]
edge-lax-db-01 ansible_host=10.10.2.10
EOF
```
