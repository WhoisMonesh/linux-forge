```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/events.json
{"apps":[{"name":"events","instances":"max","exec_mode":"cluster","env":{"PORT":8725}}]}
EOF
```
