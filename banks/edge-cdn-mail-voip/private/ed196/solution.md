```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/batch.yml
hostname: batch.edge.example.com
service: http://127.0.0.1:8809
EOF
```
