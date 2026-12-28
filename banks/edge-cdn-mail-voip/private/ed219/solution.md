```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/evt.yml
hostname: evt.edge.example.com
service: http://127.0.0.1:8832
EOF
```
