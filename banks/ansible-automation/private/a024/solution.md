```bash
mkdir -p /opt/ansible/inventories/edge-sao
cat <<'EOF' > /opt/ansible/inventories/edge-sao/hosts.ini
[edge-sao_web]
edge-sao-web-01 ansible_host=10.10.1.10
edge-sao-web-02 ansible_host=10.10.1.11

[edge-sao_db]
edge-sao-db-01 ansible_host=10.10.2.10
EOF
```
