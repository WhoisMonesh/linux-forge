```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/loki_agent.yml
---
role_name: loki_agent
app_env: production
enable_tls: true
EOF
```
