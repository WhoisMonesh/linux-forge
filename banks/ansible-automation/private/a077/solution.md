```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/tls_certbot.yml
---
role_name: tls_certbot
app_env: production
enable_tls: true
EOF
```
