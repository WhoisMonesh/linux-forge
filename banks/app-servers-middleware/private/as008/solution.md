```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/billing.cfg
frontend fe_billing
    bind *:8508
    default_backend be_billing
backend be_billing
    option httpchk GET /healthz
    server s1 127.0.0.1:9508 check
EOF
```
