```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/metrics-api.conf
server {
    listen 80;
    server_name metrics-api.internal;
    location / { proxy_pass http://127.0.0.1:8120; }
}
EOF
ln -sfn /etc/nginx/sites-available/metrics-api.conf /etc/nginx/sites-enabled/metrics-api.conf
```
