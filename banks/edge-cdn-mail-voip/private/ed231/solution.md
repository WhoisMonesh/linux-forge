```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/grpc.yml
hostname: grpc.edge.example.com
service: http://127.0.0.1:8844
EOF
```
