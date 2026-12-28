```bash
mkdir -p /etc/pm2
cat <<'EOF' > /etc/pm2/grpc.json
{"apps":[{"name":"grpc","instances":"max","exec_mode":"cluster","env":{"PORT":8737}}]}
EOF
```
