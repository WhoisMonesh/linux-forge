#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/helpdesk.cfg
# HAProxy / Middleware configuration (helpdesk.cfg | as038)
# Managed by platform-middleware team
frontend fe_helpdesk
    bind *:19999
    default_backend be_helpdesk
backend be_helpdesk
    option httpchk GET /healthz
    server s1 127.0.0.1:9538 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
