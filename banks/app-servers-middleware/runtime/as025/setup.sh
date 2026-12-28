#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/events.cfg
# HAProxy / Middleware configuration (events.cfg | as025)
# Managed by platform-middleware team
frontend fe_events
    bind *:19999
    default_backend be_events
backend be_events
    option httpchk GET /healthz
    server s1 127.0.0.1:9525 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
