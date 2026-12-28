```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/grafana_dash.yml
---
role_name: grafana_dash
app_env: production
enable_tls: true
EOF
```
