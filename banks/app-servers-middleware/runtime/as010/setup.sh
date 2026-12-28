#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/booking.cfg
# HAProxy / Middleware configuration (booking.cfg | as010)
# Managed by platform-middleware team
frontend fe_booking
    bind *:19999
    default_backend be_booking
backend be_booking
    option httpchk GET /healthz
    server s1 127.0.0.1:9510 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
