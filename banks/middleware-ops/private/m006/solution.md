```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/shipping-api.conf
server {
    listen 80;
    server_name shipping-api.internal;
    location / { proxy_pass http://127.0.0.1:8105; }
}
EOF
ln -sfn /etc/nginx/sites-available/shipping-api.conf /etc/nginx/sites-enabled/shipping-api.conf
```
