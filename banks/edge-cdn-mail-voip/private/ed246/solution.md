```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/map.yml
hostname: map.edge.example.com
service: http://127.0.0.1:8859
EOF
```
