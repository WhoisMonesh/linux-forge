```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/flag.yml
hostname: flag.edge.example.com
service: http://127.0.0.1:8837
EOF
```
