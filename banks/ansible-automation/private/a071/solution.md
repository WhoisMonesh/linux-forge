```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/ufw_policy.yml
---
role_name: ufw_policy
app_env: production
enable_tls: true
EOF
```
