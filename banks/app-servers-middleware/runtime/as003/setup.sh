#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/analytics.cfg
# HAProxy / Middleware configuration (analytics.cfg | as003)
# Managed by platform-middleware team
frontend fe_analytics
    bind *:19999
    default_backend be_analytics
backend be_analytics
    option httpchk GET /healthz
    server s1 127.0.0.1:9503 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
