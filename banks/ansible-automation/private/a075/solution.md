```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/sudoers_mgmt.yml
---
role_name: sudoers_mgmt
app_env: production
enable_tls: true
EOF
```
