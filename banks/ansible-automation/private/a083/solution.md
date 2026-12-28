```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/lvm_storage.yml
---
role_name: lvm_storage
app_env: production
enable_tls: true
EOF
```
