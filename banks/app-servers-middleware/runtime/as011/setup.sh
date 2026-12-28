#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/cart.cfg
# HAProxy / Middleware configuration (cart.cfg | as011)
# Managed by platform-middleware team
frontend fe_cart
    bind *:19999
    default_backend be_cart
backend be_cart
    option httpchk GET /healthz
    server s1 127.0.0.1:9511 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
