```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/boot.yml
hostname: boot.edge.example.com
service: http://127.0.0.1:8812
EOF
```
