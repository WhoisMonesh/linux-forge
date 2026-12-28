#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/auth.cfg
# HAProxy / Middleware configuration (auth.cfg | as007)
# Managed by platform-middleware team
frontend fe_auth
    bind *:19999
    default_backend be_auth
backend be_auth
    option httpchk GET /healthz
    server s1 127.0.0.1:9507 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
