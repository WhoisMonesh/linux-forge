```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/gw.yml
hostname: gw.edge.example.com
service: http://127.0.0.1:8845
EOF
```
