```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/mail.yml
hostname: mail.edge.example.com
service: http://127.0.0.1:8858
EOF
```
