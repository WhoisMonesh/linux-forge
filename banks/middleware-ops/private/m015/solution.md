```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/reports-api.conf
server {
    listen 80;
    server_name reports-api.internal;
    location / { proxy_pass http://127.0.0.1:8114; }
}
EOF
ln -sfn /etc/nginx/sites-available/reports-api.conf /etc/nginx/sites-enabled/reports-api.conf
```
