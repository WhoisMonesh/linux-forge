```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/checkout.json
{"apps":[{"name":"checkout","instances":"max","exec_mode":"cluster","env":{"PORT":8715}}]}
EOF
```
