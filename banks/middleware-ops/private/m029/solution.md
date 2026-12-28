```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/pdf-worker.conf
server {
    listen 80;
    server_name pdf-worker.internal;
    location / { proxy_pass http://127.0.0.1:8128; }
}
EOF
ln -sfn /etc/nginx/sites-available/pdf-worker.conf /etc/nginx/sites-enabled/pdf-worker.conf
```
