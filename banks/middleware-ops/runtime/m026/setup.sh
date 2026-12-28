#!/usr/bin/env bash
mkdir -p /etc/nginx/sites-available
mkdir -p /etc/nginx/sites-enabled
cat <<'EOF' > /etc/nginx/sites-available/grpc-edge.conf
# Nginx production configuration (grpc-edge.conf | m026)
server {
    listen 80;
    server_name grpc-edge.internal;
    location / { proxy_pass http://STALE_ADDR_M026; }
}
# Baseline headers enforced by reverse-proxy include
EOF
