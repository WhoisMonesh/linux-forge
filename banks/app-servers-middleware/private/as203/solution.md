```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/analytics.json
{"apps":[{"name":"analytics","instances":"max","exec_mode":"cluster","env":{"PORT":8703}}]}
EOF
```
