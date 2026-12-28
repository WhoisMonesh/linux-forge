#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/pdf-worker.conf
# Nginx production configuration (pdf-worker.conf | m029)
server {
    listen 80;
    server_name pdf-worker.internal;
    location / { proxy_pass http://STALE_ADDR_M029; }
}
# Baseline headers enforced by reverse-proxy include
EOF
