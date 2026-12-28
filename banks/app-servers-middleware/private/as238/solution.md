```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/helpdesk.json
{"apps":[{"name":"helpdesk","instances":"max","exec_mode":"cluster","env":{"PORT":8738}}]}
EOF
```
