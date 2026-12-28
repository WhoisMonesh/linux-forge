```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/crm.cfg
frontend fe_crm
    bind *:8518
    default_backend be_crm
backend be_crm
    option httpchk GET /healthz
    server s1 127.0.0.1:9518 check
EOF
```
