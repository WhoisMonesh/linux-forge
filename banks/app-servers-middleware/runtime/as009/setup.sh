#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/blog.cfg
# HAProxy / Middleware configuration (blog.cfg | as009)
# Managed by platform-middleware team
frontend fe_blog
    bind *:19999
    default_backend be_blog
backend be_blog
    option httpchk GET /healthz
    server s1 127.0.0.1:9509 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
