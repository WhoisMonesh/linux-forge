```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/export.json
{"apps":[{"name":"export","instances":"max","exec_mode":"cluster","env":{"PORT":8726}}]}
EOF
```
