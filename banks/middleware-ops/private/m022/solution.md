```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/flags-api.conf
server {
    listen 80;
    server_name flags-api.internal;
    location / { proxy_pass http://127.0.0.1:8121; }
}
EOF
ln -sfn /etc/nginx/sites-available/flags-api.conf /etc/nginx/sites-enabled/flags-api.conf
```
