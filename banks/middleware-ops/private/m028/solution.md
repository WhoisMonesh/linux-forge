```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/cdn-origin.conf
server {
    listen 80;
    server_name cdn-origin.internal;
    location / { proxy_pass http://127.0.0.1:8127; }
}
EOF
ln -sfn /etc/nginx/sites-available/cdn-origin.conf /etc/nginx/sites-enabled/cdn-origin.conf
```
