```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/iam.yml
hostname: iam.edge.example.com
service: http://127.0.0.1:8849
EOF
```
