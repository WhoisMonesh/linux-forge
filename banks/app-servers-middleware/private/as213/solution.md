```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/cdn.json
{"apps":[{"name":"cdn","instances":"max","exec_mode":"cluster","env":{"PORT":8713}}]}
EOF
```
