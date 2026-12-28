```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/audit-api.conf
server {
    listen 80;
    server_name audit-api.internal;
    location / { proxy_pass http://127.0.0.1:8117; }
}
EOF
ln -sfn /etc/nginx/sites-available/audit-api.conf /etc/nginx/sites-enabled/audit-api.conf
```
