#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/audit.cfg
# HAProxy / Middleware configuration (audit.cfg | as006)
# Managed by platform-middleware team
frontend fe_audit
    bind *:19999
    default_backend be_audit
backend be_audit
    option httpchk GET /healthz
    server s1 127.0.0.1:9506 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
