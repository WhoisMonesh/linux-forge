```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/swap_setup.yml
---
role_name: swap_setup
app_env: production
enable_tls: true
EOF
```
