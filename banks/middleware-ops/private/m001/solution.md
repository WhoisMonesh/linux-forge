```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/payments-api.conf
server {
    listen 80;
    server_name payments-api.internal;
    location / { proxy_pass http://127.0.0.1:8100; }
}
EOF
ln -sfn /etc/nginx/sites-available/payments-api.conf /etc/nginx/sites-enabled/payments-api.conf
```
