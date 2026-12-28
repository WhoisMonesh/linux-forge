```bash
mkdir -p /etc/nginx/sites-available
cat <<'EOF' > /etc/nginx/sites-available/graphql-gw.conf
server {
    listen 80;
    server_name graphql-gw.internal;
    location / { proxy_pass http://127.0.0.1:8124; }
}
EOF
ln -sfn /etc/nginx/sites-available/graphql-gw.conf /etc/nginx/sites-enabled/graphql-gw.conf
```
