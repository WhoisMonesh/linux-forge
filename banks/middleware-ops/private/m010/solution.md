```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/analytics-api.conf
server {
    listen 80;
    server_name analytics-api.internal;
    location / { proxy_pass http://127.0.0.1:8109; }
}
EOF
ln -sfn /etc/nginx/sites-available/analytics-api.conf /etc/nginx/sites-enabled/analytics-api.conf
```
