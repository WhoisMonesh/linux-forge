#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/cdn.cfg
# HAProxy / Middleware configuration (cdn.cfg | as013)
# Managed by platform-middleware team
frontend fe_cdn
    bind *:19999
    default_backend be_cdn
backend be_cdn
    option httpchk GET /healthz
    server s1 127.0.0.1:9513 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
