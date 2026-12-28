```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/meta.yml
hostname: meta.edge.example.com
service: http://127.0.0.1:8861
EOF
```
