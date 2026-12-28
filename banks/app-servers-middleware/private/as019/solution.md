```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/dashboard.cfg
frontend fe_dashboard
    bind *:8519
    default_backend be_dashboard
backend be_dashboard
    option httpchk GET /healthz
    server s1 127.0.0.1:9519 check
EOF
```
