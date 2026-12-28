```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/backup_s3.yml
---
role_name: backup_s3
app_env: production
enable_tls: true
EOF
```
