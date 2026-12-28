```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/ingestion-api.conf
server {
    listen 80;
    server_name ingestion-api.internal;
    location / { proxy_pass http://127.0.0.1:8119; }
}
EOF
ln -sfn /etc/nginx/sites-available/ingestion-api.conf /etc/nginx/sites-enabled/ingestion-api.conf
```
