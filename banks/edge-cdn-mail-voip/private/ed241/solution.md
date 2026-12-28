```bash
mkdir -p /etc/cloudflared/conf.d
cat <<'EOF' > /etc/cloudflared/conf.d/job.yml
hostname: job.edge.example.com
service: http://127.0.0.1:8854
EOF
```
