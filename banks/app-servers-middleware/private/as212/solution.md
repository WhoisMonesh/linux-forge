```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/catalog.json
{"apps":[{"name":"catalog","instances":"max","exec_mode":"cluster","env":{"PORT":8712}}]}
EOF
```
