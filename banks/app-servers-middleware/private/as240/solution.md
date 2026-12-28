```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/identity.json
{"apps":[{"name":"identity","instances":"max","exec_mode":"cluster","env":{"PORT":8740}}]}
EOF
```
