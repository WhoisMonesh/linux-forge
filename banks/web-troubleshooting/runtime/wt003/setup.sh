#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-enabled/fix502-analytics.conf
server {
    listen 80;
    server_name analytics.internal;
    location / {
        proxy_pass http://127.0.0.1:19999;
        proxy_set_header Host $host;
    }
}
EOF
