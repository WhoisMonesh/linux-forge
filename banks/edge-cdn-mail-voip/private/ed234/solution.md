```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/hook.yml
hostname: hook.edge.example.com
service: http://127.0.0.1:8847
EOF
```
