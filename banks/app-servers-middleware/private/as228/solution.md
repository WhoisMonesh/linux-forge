```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/files.json
{"apps":[{"name":"files","instances":"max","exec_mode":"cluster","env":{"PORT":8728}}]}
EOF
```
