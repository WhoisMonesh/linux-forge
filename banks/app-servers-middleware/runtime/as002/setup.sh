#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/admin.cfg
# HAProxy / Middleware configuration (admin.cfg | as002)
# Managed by platform-middleware team
frontend fe_admin
    bind *:19999
    default_backend be_admin
backend be_admin
    option httpchk GET /healthz
    server s1 127.0.0.1:9502 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
