```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/feed.json
{"apps":[{"name":"feed","instances":"max","exec_mode":"cluster","env":{"PORT":8727}}]}
EOF
```
