```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/hr.cfg
frontend fe_hr
    bind *:8539
    default_backend be_hr
backend be_hr
    option httpchk GET /healthz
    server s1 127.0.0.1:9539 check
EOF
```
