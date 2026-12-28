#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/hr.cfg
# HAProxy / Middleware configuration (hr.cfg | as039)
# Managed by platform-middleware team
frontend fe_hr
    bind *:19999
    default_backend be_hr
backend be_hr
    option httpchk GET /healthz
    server s1 127.0.0.1:9539 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
