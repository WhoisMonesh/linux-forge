```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/exp.yml
hostname: exp.edge.example.com
service: http://127.0.0.1:8833
EOF
```
