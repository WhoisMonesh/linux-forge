```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cache.yml
hostname: cache.edge.example.com
service: http://127.0.0.1:8814
EOF
```
