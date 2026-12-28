```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/elk_shipper.yml
---
role_name: elk_shipper
app_env: production
enable_tls: true
EOF
```
