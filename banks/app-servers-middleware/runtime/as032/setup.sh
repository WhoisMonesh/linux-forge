#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/forum.cfg
# HAProxy / Middleware configuration (forum.cfg | as032)
# Managed by platform-middleware team
frontend fe_forum
    bind *:19999
    default_backend be_forum
backend be_forum
    option httpchk GET /healthz
    server s1 127.0.0.1:9532 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
