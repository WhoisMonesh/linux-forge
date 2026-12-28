```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/inventory-api.conf
server {
    listen 80;
    server_name inventory-api.internal;
    location / { proxy_pass http://127.0.0.1:8102; }
}
EOF
ln -sfn /etc/nginx/sites-available/inventory-api.conf /etc/nginx/sites-enabled/inventory-api.conf
```
