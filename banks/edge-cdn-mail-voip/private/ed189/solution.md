```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/alert.yml
hostname: alert.edge.example.com
service: http://127.0.0.1:8802
EOF
```
