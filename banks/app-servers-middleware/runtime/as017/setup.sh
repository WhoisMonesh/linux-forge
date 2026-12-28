#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/config.cfg
# HAProxy / Middleware configuration (config.cfg | as017)
# Managed by platform-middleware team
frontend fe_config
    bind *:19999
    default_backend be_config
backend be_config
    option httpchk GET /healthz
    server s1 127.0.0.1:9517 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
