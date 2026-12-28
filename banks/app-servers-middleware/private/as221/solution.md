```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/docs.json
{"apps":[{"name":"docs","instances":"max","exec_mode":"cluster","env":{"PORT":8721}}]}
EOF
```
