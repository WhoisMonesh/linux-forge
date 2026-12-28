```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/webhook-api.conf
server {
    listen 80;
    server_name webhook-api.internal;
    location / { proxy_pass http://127.0.0.1:8110; }
}
EOF
ln -sfn /etc/nginx/sites-available/webhook-api.conf /etc/nginx/sites-enabled/webhook-api.conf
```
