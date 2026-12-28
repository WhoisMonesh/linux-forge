#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/feed.cfg
# HAProxy / Middleware configuration (feed.cfg | as027)
# Managed by platform-middleware team
frontend fe_feed
    bind *:19999
    default_backend be_feed
backend be_feed
    option httpchk GET /healthz
    server s1 127.0.0.1:9527 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
