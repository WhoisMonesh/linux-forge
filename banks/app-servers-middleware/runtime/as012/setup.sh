#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/catalog.cfg
# HAProxy / Middleware configuration (catalog.cfg | as012)
# Managed by platform-middleware team
frontend fe_catalog
    bind *:19999
    default_backend be_catalog
backend be_catalog
    option httpchk GET /healthz
    server s1 127.0.0.1:9512 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
