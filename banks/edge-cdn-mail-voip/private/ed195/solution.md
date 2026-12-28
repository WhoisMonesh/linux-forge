```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/bak.yml
hostname: bak.edge.example.com
service: http://127.0.0.1:8808
EOF
```
