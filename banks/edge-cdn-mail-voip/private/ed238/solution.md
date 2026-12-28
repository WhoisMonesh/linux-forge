```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/img.yml
hostname: img.edge.example.com
service: http://127.0.0.1:8851
EOF
```
