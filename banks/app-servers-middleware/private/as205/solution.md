```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/assets.json
{"apps":[{"name":"assets","instances":"max","exec_mode":"cluster","env":{"PORT":8705}}]}
EOF
```
