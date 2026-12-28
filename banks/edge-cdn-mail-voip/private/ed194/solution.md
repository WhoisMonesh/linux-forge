```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/auto.yml
hostname: auto.edge.example.com
service: http://127.0.0.1:8807
EOF
```
