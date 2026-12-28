```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/cart.json
{"apps":[{"name":"cart","instances":"max","exec_mode":"cluster","env":{"PORT":8711}}]}
EOF
```
