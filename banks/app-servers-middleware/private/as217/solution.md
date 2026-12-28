```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/config.json
{"apps":[{"name":"config","instances":"max","exec_mode":"cluster","env":{"PORT":8717}}]}
EOF
```
