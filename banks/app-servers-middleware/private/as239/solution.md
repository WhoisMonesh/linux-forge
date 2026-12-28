```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/hr.json
{"apps":[{"name":"hr","instances":"max","exec_mode":"cluster","env":{"PORT":8739}}]}
EOF
```
