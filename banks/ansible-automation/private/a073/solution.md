```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/sysctl_tuning.yml
---
role_name: sysctl_tuning
app_env: production
enable_tls: true
EOF
```
