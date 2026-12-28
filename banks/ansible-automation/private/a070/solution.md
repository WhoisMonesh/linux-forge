```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/ssh_hardening.yml
---
role_name: ssh_hardening
app_env: production
enable_tls: true
EOF
```
