```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/logrotate_app.yml
---
role_name: logrotate_app
app_env: production
enable_tls: true
EOF
```
