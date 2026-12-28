```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/orders-api.conf
server {
    listen 80;
    server_name orders-api.internal;
    location / { proxy_pass http://127.0.0.1:8101; }
}
EOF
ln -sfn /etc/nginx/sites-available/orders-api.conf /etc/nginx/sites-enabled/orders-api.conf
```
