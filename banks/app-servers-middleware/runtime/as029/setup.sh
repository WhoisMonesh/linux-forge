#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/finance.cfg
# HAProxy / Middleware configuration (finance.cfg | as029)
# Managed by platform-middleware team
frontend fe_finance
    bind *:19999
    default_backend be_finance
backend be_finance
    option httpchk GET /healthz
    server s1 127.0.0.1:9529 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
