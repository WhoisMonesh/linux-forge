#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/identity.cfg
# HAProxy / Middleware configuration (identity.cfg | as040)
# Managed by platform-middleware team
frontend fe_identity
    bind *:19999
    default_backend be_identity
backend be_identity
    option httpchk GET /healthz
    server s1 127.0.0.1:9540 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
