#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/dashboard.cfg
# HAProxy / Middleware configuration (dashboard.cfg | as019)
# Managed by platform-middleware team
frontend fe_dashboard
    bind *:19999
    default_backend be_dashboard
backend be_dashboard
    option httpchk GET /healthz
    server s1 127.0.0.1:9519 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
