```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/events.cfg
frontend fe_events
    bind *:8525
    default_backend be_events
backend be_events
    option httpchk GET /healthz
    server s1 127.0.0.1:9525 check
EOF
```
