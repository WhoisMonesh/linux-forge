#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-enabled/fix502-auth.conf
server {
    listen 80;
    server_name auth.internal;
    location / {
        proxy_pass http://127.0.0.1:19999;
        proxy_set_header Host $host;
    }
}
EOF
