```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/data.json
{"apps":[{"name":"data","instances":"max","exec_mode":"cluster","env":{"PORT":8720}}]}
EOF
```
