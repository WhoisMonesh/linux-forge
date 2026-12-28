```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/cdn.cfg
frontend fe_cdn
    bind *:8513
    default_backend be_cdn
backend be_cdn
    option httpchk GET /healthz
    server s1 127.0.0.1:9513 check
EOF
```
