```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/crm.json
{"apps":[{"name":"crm","instances":"max","exec_mode":"cluster","env":{"PORT":8718}}]}
EOF
```
