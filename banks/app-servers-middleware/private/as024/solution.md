```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/erp.cfg
frontend fe_erp
    bind *:8524
    default_backend be_erp
backend be_erp
    option httpchk GET /healthz
    server s1 127.0.0.1:9524 check
EOF
```
