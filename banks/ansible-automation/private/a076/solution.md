```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/cron_jobs.yml
---
role_name: cron_jobs
app_env: production
enable_tls: true
EOF
```
