```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/cms.json
{"apps":[{"name":"cms","instances":"max","exec_mode":"cluster","env":{"PORT":8716}}]}
EOF
```
