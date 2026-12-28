```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/search-api.conf
server {
    listen 80;
    server_name search-api.internal;
    location / { proxy_pass http://127.0.0.1:8104; }
}
EOF
ln -sfn /etc/nginx/sites-available/search-api.conf /etc/nginx/sites-enabled/search-api.conf
```
