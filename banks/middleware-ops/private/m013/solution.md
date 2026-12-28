```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/pricing-api.conf
server {
    listen 80;
    server_name pricing-api.internal;
    location / { proxy_pass http://127.0.0.1:8112; }
}
EOF
ln -sfn /etc/nginx/sites-available/pricing-api.conf /etc/nginx/sites-enabled/pricing-api.conf
```
