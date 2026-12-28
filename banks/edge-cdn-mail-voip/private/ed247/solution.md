```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/mesh.yml
hostname: mesh.edge.example.com
service: http://127.0.0.1:8860
EOF
```
