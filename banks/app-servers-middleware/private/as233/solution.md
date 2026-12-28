```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/fraud.json
{"apps":[{"name":"fraud","instances":"max","exec_mode":"cluster","env":{"PORT":8733}}]}
EOF
```
