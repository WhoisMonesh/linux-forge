#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/checkout.cfg
# HAProxy / Middleware configuration (checkout.cfg | as015)
# Managed by platform-middleware team
frontend fe_checkout
    bind *:19999
    default_backend be_checkout
backend be_checkout
    option httpchk GET /healthz
    server s1 127.0.0.1:9515 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
