```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/email.json
{"apps":[{"name":"email","instances":"max","exec_mode":"cluster","env":{"PORT":8723}}]}
EOF
```
