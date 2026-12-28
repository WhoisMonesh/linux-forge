```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/bus.yml
hostname: bus.edge.example.com
service: http://127.0.0.1:8813
EOF
```
