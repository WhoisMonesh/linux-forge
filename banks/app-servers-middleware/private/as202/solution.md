```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/admin.json
{"apps":[{"name":"admin","instances":"max","exec_mode":"cluster","env":{"PORT":8702}}]}
EOF
```
