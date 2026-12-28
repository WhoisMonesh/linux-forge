```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/core.yml
hostname: core.edge.example.com
service: http://127.0.0.1:8823
EOF
```
