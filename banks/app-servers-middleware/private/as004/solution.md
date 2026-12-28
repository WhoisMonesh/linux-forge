```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/api.cfg
frontend fe_api
    bind *:8504
    default_backend be_api
backend be_api
    option httpchk GET /healthz
    server s1 127.0.0.1:9504 check
EOF
```
