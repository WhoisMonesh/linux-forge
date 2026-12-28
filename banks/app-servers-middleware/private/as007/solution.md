```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/auth.cfg
frontend fe_auth
    bind *:8507
    default_backend be_auth
backend be_auth
    option httpchk GET /healthz
    server s1 127.0.0.1:9507 check
EOF
```
