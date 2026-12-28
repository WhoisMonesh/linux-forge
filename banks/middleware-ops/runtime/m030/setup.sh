#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/email-worker.conf
# Nginx production configuration (email-worker.conf | m030)
server {
    listen 80;
    server_name email-worker.internal;
    location / { proxy_pass http://STALE_ADDR_M030; }
}
# Baseline headers enforced by reverse-proxy include
EOF
