```bash
mkdir -p /opt/ansible/group_vars
cat <<'EOF' > /opt/ansible/group_vars/kafka_broker.yml
---
role_name: kafka_broker
app_env: production
enable_tls: true
EOF
```
