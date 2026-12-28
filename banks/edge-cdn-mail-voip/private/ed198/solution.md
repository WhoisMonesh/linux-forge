```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/blob.yml
hostname: blob.edge.example.com
service: http://127.0.0.1:8811
EOF
```
