```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/log.yml
hostname: log.edge.example.com
service: http://127.0.0.1:8857
EOF
```
