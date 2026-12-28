```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/calc.yml
hostname: calc.edge.example.com
service: http://127.0.0.1:8815
EOF
```
