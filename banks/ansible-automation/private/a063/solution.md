```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/postgres_ha.yml
---
role_name: postgres_ha
app_env: production
enable_tls: true
EOF
```
