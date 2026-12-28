```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/nginx_vhost.yml
---
role_name: nginx_vhost
app_env: production
enable_tls: true
EOF
```
