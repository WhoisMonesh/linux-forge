```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/catalog-api.conf
server {
    listen 80;
    server_name catalog-api.internal;
    location / { proxy_pass http://127.0.0.1:8106; }
}
EOF
ln -sfn /etc/nginx/sites-available/catalog-api.conf /etc/nginx/sites-enabled/catalog-api.conf
```
