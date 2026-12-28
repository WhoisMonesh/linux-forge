```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/cli.yml
hostname: cli.edge.example.com
service: http://127.0.0.1:8821
EOF
```
