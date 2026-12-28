```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/billing-api.conf
server {
    listen 80;
    server_name billing-api.internal;
    location / { proxy_pass http://127.0.0.1:8108; }
}
EOF
ln -sfn /etc/nginx/sites-available/billing-api.conf /etc/nginx/sites-enabled/billing-api.conf
```
