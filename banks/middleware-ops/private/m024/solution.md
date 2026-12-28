```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/sessions-api.conf
server {
    listen 80;
    server_name sessions-api.internal;
    location / { proxy_pass http://127.0.0.1:8123; }
}
EOF
ln -sfn /etc/nginx/sites-available/sessions-api.conf /etc/nginx/sites-enabled/sessions-api.conf
```
