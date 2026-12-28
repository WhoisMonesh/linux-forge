```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/db.yml
hostname: db.edge.example.com
service: http://127.0.0.1:8827
EOF
```
