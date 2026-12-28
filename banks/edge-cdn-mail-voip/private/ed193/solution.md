```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/auth.yml
hostname: auth.edge.example.com
service: http://127.0.0.1:8806
EOF
```
