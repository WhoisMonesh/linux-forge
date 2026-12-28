#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/graphql.cfg
# HAProxy / Middleware configuration (graphql.cfg | as036)
# Managed by platform-middleware team
frontend fe_graphql
    bind *:19999
    default_backend be_graphql
backend be_graphql
    option httpchk GET /healthz
    server s1 127.0.0.1:9536 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
