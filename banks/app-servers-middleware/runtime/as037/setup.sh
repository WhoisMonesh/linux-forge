#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/grpc.cfg
# HAProxy / Middleware configuration (grpc.cfg | as037)
# Managed by platform-middleware team
frontend fe_grpc
    bind *:19999
    default_backend be_grpc
backend be_grpc
    option httpchk GET /healthz
    server s1 127.0.0.1:9537 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
