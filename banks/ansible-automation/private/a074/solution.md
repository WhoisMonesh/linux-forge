```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/user_mgmt.yml
---
role_name: user_mgmt
app_env: production
enable_tls: true
EOF
```
