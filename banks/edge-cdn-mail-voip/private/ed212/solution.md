```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cron.yml
hostname: cron.edge.example.com
service: http://127.0.0.1:8825
EOF
```
