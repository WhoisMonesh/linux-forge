```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/dashboard.json
{"apps":[{"name":"dashboard","instances":"max","exec_mode":"cluster","env":{"PORT":8719}}]}
EOF
```
