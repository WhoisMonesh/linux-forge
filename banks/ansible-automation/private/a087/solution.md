```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/k3s_agent.yml
---
role_name: k3s_agent
app_env: production
enable_tls: true
EOF
```
