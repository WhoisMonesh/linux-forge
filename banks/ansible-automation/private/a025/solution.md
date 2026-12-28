```bash
mkdir -p /opt/ansible/inventories/edge-yyz
cat <<'EOF' > /opt/ansible/inventories/edge-yyz/hosts.ini
[edge-yyz_web]
edge-yyz-web-01 ansible_host=10.10.1.10
edge-yyz-web-02 ansible_host=10.10.1.11

[edge-yyz_db]
edge-yyz-db-01 ansible_host=10.10.2.10
EOF
```
