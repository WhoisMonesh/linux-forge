```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/forum.json
{"apps":[{"name":"forum","instances":"max","exec_mode":"cluster","env":{"PORT":8732}}]}
EOF
```
