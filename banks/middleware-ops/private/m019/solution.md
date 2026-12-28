```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/scheduler-api.conf
server {
    listen 80;
    server_name scheduler-api.internal;
    location / { proxy_pass http://127.0.0.1:8118; }
}
EOF
ln -sfn /etc/nginx/sites-available/scheduler-api.conf /etc/nginx/sites-enabled/scheduler-api.conf
```
