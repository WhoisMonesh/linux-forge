```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/flow.yml
hostname: flow.edge.example.com
service: http://127.0.0.1:8838
EOF
```
