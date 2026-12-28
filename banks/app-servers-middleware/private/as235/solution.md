```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/geo.json
{"apps":[{"name":"geo","instances":"max","exec_mode":"cluster","env":{"PORT":8735}}]}
EOF
```
