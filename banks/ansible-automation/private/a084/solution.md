```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/git_deploy.yml
---
role_name: git_deploy
app_env: production
enable_tls: true
EOF
```
