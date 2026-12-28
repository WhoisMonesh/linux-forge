```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/workers.conf
worker_processes auto;
EOF
```
