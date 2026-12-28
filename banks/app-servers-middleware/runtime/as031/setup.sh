#!/usr/bin/env bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/forms.cfg
# HAProxy / Middleware configuration (forms.cfg | as031)
# Managed by platform-middleware team
frontend fe_forms
    bind *:19999
    default_backend be_forms
backend be_forms
    option httpchk GET /healthz
    server s1 127.0.0.1:9531 check
    option  dontlognull
    timeout connect 5s
    timeout client  30s
    timeout server  30s
EOF
