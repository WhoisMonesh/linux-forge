```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/checkout.cfg
frontend fe_checkout
    bind *:8515
    default_backend be_checkout
backend be_checkout
    option httpchk GET /healthz
    server s1 127.0.0.1:9515 check
EOF
```
