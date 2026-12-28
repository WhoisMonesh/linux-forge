```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/catalog.cfg
frontend fe_catalog
    bind *:8512
    default_backend be_catalog
backend be_catalog
    option httpchk GET /healthz
    server s1 127.0.0.1:9512 check
EOF
```
