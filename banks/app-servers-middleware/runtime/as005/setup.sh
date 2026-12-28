#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/assets.cfg
# HAProxy / Middleware configuration (assets.cfg | as005)
# Managed by platform-middleware team
frontend fe_assets
    bind *:19999
    default_backend be_assets
backend be_assets
    option httpchk GET /healthz
    server s1 127.0.0.1:9505 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
