```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/auditd_cis.yml
---
role_name: auditd_cis
app_env: production
enable_tls: true
EOF
```
