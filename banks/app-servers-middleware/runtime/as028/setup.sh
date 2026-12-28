#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/files.cfg
# HAProxy / Middleware configuration (files.cfg | as028)
# Managed by platform-middleware team
frontend fe_files
    bind *:19999
    default_backend be_files
backend be_files
    option httpchk GET /healthz
    server s1 127.0.0.1:9528 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
