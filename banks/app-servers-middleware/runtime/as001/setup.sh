#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/accounts.cfg
# HAProxy / Middleware configuration (accounts.cfg | as001)
# Managed by platform-middleware team
frontend fe_accounts
    bind *:19999
    default_backend be_accounts
backend be_accounts
    option httpchk GET /healthz
    server s1 127.0.0.1:9501 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
