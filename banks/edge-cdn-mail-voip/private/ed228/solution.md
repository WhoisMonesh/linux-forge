```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/geo.yml
hostname: geo.edge.example.com
service: http://127.0.0.1:8841
EOF
```
