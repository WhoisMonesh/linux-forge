```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/helpdesk.cfg
frontend fe_helpdesk
    bind *:8538
    default_backend be_helpdesk
backend be_helpdesk
    option httpchk GET /healthz
    server s1 127.0.0.1:9538 check
EOF
```
