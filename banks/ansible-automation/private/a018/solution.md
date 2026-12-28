```bash
mkdir -p /opt/ansible/inventories/edge-nyc
cat <<'EOF' > /opt/ansible/inventories/edge-nyc/hosts.ini
[edge-nyc_web]
edge-nyc-web-01 ansible_host=10.10.1.10
edge-nyc-web-02 ansible_host=10.10.1.11

[edge-nyc_db]
edge-nyc-db-01 ansible_host=10.10.2.10
EOF
```
