```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/finance.cfg
frontend fe_finance
    bind *:8529
    default_backend be_finance
backend be_finance
    option httpchk GET /healthz
    server s1 127.0.0.1:9529 check
EOF
```
