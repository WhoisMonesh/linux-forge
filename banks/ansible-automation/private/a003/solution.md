```bash
mkdir -p /opt/ansible/inventories/stage
cat <<'EOF' > /opt/ansible/inventories/stage/hosts.ini
[stage_web]
stage-web-01 ansible_host=10.10.1.10
stage-web-02 ansible_host=10.10.1.11

[stage_db]
stage-db-01 ansible_host=10.10.2.10
EOF
```
