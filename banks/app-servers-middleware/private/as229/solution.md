```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/finance.json
{"apps":[{"name":"finance","instances":"max","exec_mode":"cluster","env":{"PORT":8729}}]}
EOF
```
