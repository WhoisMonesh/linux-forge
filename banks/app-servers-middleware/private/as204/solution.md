```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/api.json
{"apps":[{"name":"api","instances":"max","exec_mode":"cluster","env":{"PORT":8704}}]}
EOF
```
