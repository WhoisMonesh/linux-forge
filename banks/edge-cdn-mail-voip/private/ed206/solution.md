```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/chat.yml
hostname: chat.edge.example.com
service: http://127.0.0.1:8819
EOF
```
