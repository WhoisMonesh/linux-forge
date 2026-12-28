#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/export.cfg
# HAProxy / Middleware configuration (export.cfg | as026)
# Managed by platform-middleware team
frontend fe_export
    bind *:19999
    default_backend be_export
backend be_export
    option httpchk GET /healthz
    server s1 127.0.0.1:9526 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
