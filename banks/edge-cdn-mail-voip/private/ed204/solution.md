```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cdn.yml
hostname: cdn.edge.example.com
service: http://127.0.0.1:8817
EOF
```
