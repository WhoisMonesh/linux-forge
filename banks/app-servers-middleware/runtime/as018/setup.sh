#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/crm.cfg
# HAProxy / Middleware configuration (crm.cfg | as018)
# Managed by platform-middleware team
frontend fe_crm
    bind *:19999
    default_backend be_crm
backend be_crm
    option httpchk GET /healthz
    server s1 127.0.0.1:9518 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
