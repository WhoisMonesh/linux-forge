```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/audit.cfg
frontend fe_audit
    bind *:8506
    default_backend be_audit
backend be_audit
    option httpchk GET /healthz
    server s1 127.0.0.1:9506 check
EOF
```
