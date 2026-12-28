#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/cms.cfg
# HAProxy / Middleware configuration (cms.cfg | as016)
# Managed by platform-middleware team
frontend fe_cms
    bind *:19999
    default_backend be_cms
backend be_cms
    option httpchk GET /healthz
    server s1 127.0.0.1:9516 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
