```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/loyalty-api.conf
server {
    listen 80;
    server_name loyalty-api.internal;
    location / { proxy_pass http://127.0.0.1:8113; }
}
EOF
ln -sfn /etc/nginx/sites-available/loyalty-api.conf /etc/nginx/sites-enabled/loyalty-api.conf
```
