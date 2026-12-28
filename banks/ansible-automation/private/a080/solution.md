```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/ntp_chrony.yml
---
role_name: ntp_chrony
app_env: production
enable_tls: true
EOF
```
