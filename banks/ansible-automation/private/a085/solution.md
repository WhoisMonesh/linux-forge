```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/blue_green.yml
---
role_name: blue_green
app_env: production
enable_tls: true
EOF
```
