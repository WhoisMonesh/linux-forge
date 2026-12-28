```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/graphql.json
{"apps":[{"name":"graphql","instances":"max","exec_mode":"cluster","env":{"PORT":8736}}]}
EOF
```
