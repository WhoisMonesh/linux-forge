```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/gateway.json
{"apps":[{"name":"gateway","instances":"max","exec_mode":"cluster","env":{"PORT":8734}}]}
EOF
```
