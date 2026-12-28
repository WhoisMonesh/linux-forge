#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/erp.cfg
# HAProxy / Middleware configuration (erp.cfg | as024)
# Managed by platform-middleware team
frontend fe_erp
    bind *:19999
    default_backend be_erp
backend be_erp
    option httpchk GET /healthz
    server s1 127.0.0.1:9524 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
