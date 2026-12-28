```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/file.yml
hostname: file.edge.example.com
service: http://127.0.0.1:8835
EOF
```
