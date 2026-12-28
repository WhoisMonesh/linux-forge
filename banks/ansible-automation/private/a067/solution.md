```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/prom_scrape.yml
---
role_name: prom_scrape
app_env: production
enable_tls: true
EOF
```
