```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/accounts.json
{"apps":[{"name":"accounts","instances":"max","exec_mode":"cluster","env":{"PORT":8701}}]}
EOF
```
