#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/downloads.cfg
# HAProxy / Middleware configuration (downloads.cfg | as022)
# Managed by platform-middleware team
frontend fe_downloads
    bind *:19999
    default_backend be_downloads
backend be_downloads
    option httpchk GET /healthz
    server s1 127.0.0.1:9522 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
