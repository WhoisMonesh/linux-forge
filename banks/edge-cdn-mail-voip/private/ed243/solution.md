```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/kiosk.yml
hostname: kiosk.edge.example.com
service: http://127.0.0.1:8856
EOF
```
