#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/graphql-gw.conf
# Nginx production configuration (graphql-gw.conf | m025)
server {
    listen 80;
    server_name graphql-gw.internal;
    location / { proxy_pass http://STALE_ADDR_M025; }
}
# Baseline headers enforced by reverse-proxy include
EOF
