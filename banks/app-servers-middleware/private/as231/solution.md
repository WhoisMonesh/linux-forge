```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/forms.json
{"apps":[{"name":"forms","instances":"max","exec_mode":"cluster","env":{"PORT":8731}}]}
EOF
```
