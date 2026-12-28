#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/fraud.cfg
# HAProxy / Middleware configuration (fraud.cfg | as033)
# Managed by platform-middleware team
frontend fe_fraud
    bind *:19999
    default_backend be_fraud
backend be_fraud
    option httpchk GET /healthz
    server s1 127.0.0.1:9533 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
