#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/data.cfg
# HAProxy / Middleware configuration (data.cfg | as020)
# Managed by platform-middleware team
frontend fe_data
    bind *:19999
    default_backend be_data
backend be_data
    option httpchk GET /healthz
    server s1 127.0.0.1:9520 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
