```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/docs.yml
hostname: docs.edge.example.com
service: http://127.0.0.1:8829
EOF
```
