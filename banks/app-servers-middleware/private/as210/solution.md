```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/booking.json
{"apps":[{"name":"booking","instances":"max","exec_mode":"cluster","env":{"PORT":8710}}]}
EOF
```
