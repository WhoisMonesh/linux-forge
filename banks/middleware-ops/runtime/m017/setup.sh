#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/chat-api.conf
# Nginx production configuration (chat-api.conf | m017)
server {
    listen 80;
    server_name chat-api.internal;
    location / { proxy_pass http://STALE_ADDR_M017; }
}
# Baseline headers enforced by reverse-proxy include
EOF
