```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/data.cfg
frontend fe_data
    bind *:8520
    default_backend be_data
backend be_data
    option httpchk GET /healthz
    server s1 127.0.0.1:9520 check
EOF
```
