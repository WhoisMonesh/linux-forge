```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/k3s_server.yml
---
role_name: k3s_server
app_env: production
enable_tls: true
EOF
```
