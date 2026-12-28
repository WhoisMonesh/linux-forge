```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/docker_app.yml
---
role_name: docker_app
app_env: production
enable_tls: true
EOF
```
