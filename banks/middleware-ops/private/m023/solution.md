```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/config-api.conf
server {
    listen 80;
    server_name config-api.internal;
    location / { proxy_pass http://127.0.0.1:8122; }
}
EOF
ln -sfn /etc/nginx/sites-available/config-api.conf /etc/nginx/sites-enabled/config-api.conf
```
