#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/geo.cfg
# HAProxy / Middleware configuration (geo.cfg | as035)
# Managed by platform-middleware team
frontend fe_geo
    bind *:19999
    default_backend be_geo
backend be_geo
    option httpchk GET /healthz
    server s1 127.0.0.1:9535 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
