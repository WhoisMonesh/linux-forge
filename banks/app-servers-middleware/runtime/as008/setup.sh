#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/billing.cfg
# HAProxy / Middleware configuration (billing.cfg | as008)
# Managed by platform-middleware team
frontend fe_billing
    bind *:19999
    default_backend be_billing
backend be_billing
    option httpchk GET /healthz
    server s1 127.0.0.1:9508 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
