```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/flags.cfg
frontend fe_flags
    bind *:8530
    default_backend be_flags
backend be_flags
    option httpchk GET /healthz
    server s1 127.0.0.1:9530 check
EOF
```
