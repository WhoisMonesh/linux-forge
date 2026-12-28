```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/auth.json
{"apps":[{"name":"auth","instances":"max","exec_mode":"cluster","env":{"PORT":8707}}]}
EOF
```
