```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/form.yml
hostname: form.edge.example.com
service: http://127.0.0.1:8839
EOF
```
