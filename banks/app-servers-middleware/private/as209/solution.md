```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/blog.json
{"apps":[{"name":"blog","instances":"max","exec_mode":"cluster","env":{"PORT":8709}}]}
EOF
```
