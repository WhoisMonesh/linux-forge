#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/flags.cfg
# HAProxy / Middleware configuration (flags.cfg | as030)
# Managed by platform-middleware team
frontend fe_flags
    bind *:19999
    default_backend be_flags
backend be_flags
    option httpchk GET /healthz
    server s1 127.0.0.1:9530 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
