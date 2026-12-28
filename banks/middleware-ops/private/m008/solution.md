```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/notifications-api.conf
server {
    listen 80;
    server_name notifications-api.internal;
    location / { proxy_pass http://127.0.0.1:8107; }
}
EOF
ln -sfn /etc/nginx/sites-available/notifications-api.conf /etc/nginx/sites-enabled/notifications-api.conf
```
