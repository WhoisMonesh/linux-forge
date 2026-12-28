#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/oauth-proxy.conf
# Nginx production configuration (oauth-proxy.conf | m027)
server {
    listen 80;
    server_name oauth-proxy.internal;
    location / { proxy_pass http://STALE_ADDR_M027; }
}
# Baseline headers enforced by reverse-proxy include
EOF
