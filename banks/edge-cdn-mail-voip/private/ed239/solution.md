```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/ing.yml
hostname: ing.edge.example.com
service: http://127.0.0.1:8852
EOF
```
