```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/export.cfg
frontend fe_export
    bind *:8526
    default_backend be_export
backend be_export
    option httpchk GET /healthz
    server s1 127.0.0.1:9526 check
EOF
```
