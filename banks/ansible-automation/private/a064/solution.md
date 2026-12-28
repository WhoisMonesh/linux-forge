```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/redis_cluster.yml
---
role_name: redis_cluster
app_env: production
enable_tls: true
EOF
```
