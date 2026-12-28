```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/arch.yml
hostname: arch.edge.example.com
service: http://127.0.0.1:8805
EOF
```
