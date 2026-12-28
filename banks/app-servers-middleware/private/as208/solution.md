```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/billing.json
{"apps":[{"name":"billing","instances":"max","exec_mode":"cluster","env":{"PORT":8708}}]}
EOF
```
