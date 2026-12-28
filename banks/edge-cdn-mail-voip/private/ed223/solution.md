```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/fin.yml
hostname: fin.edge.example.com
service: http://127.0.0.1:8836
EOF
```
