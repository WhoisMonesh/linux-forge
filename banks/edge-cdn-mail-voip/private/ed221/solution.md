```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/fed.yml
hostname: fed.edge.example.com
service: http://127.0.0.1:8834
EOF
```
