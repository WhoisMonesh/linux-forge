```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/flags.json
{"apps":[{"name":"flags","instances":"max","exec_mode":"cluster","env":{"PORT":8730}}]}
EOF
```
