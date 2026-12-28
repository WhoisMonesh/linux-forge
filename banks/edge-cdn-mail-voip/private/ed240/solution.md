```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/inv.yml
hostname: inv.edge.example.com
service: http://127.0.0.1:8853
EOF
```
