```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/audit.json
{"apps":[{"name":"audit","instances":"max","exec_mode":"cluster","env":{"PORT":8706}}]}
EOF
```
