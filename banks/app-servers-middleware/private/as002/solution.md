```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/admin.cfg
frontend fe_admin
    bind *:8502
    default_backend be_admin
backend be_admin
    option httpchk GET /healthz
    server s1 127.0.0.1:9502 check
EOF
```
