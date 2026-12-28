```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/hosts_sync.yml
---
role_name: hosts_sync
app_env: production
enable_tls: true
EOF
```
