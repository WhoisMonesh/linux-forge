```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/downloads.json
{"apps":[{"name":"downloads","instances":"max","exec_mode":"cluster","env":{"PORT":8722}}]}
EOF
```
