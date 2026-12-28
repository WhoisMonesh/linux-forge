```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/cart.cfg
frontend fe_cart
    bind *:8511
    default_backend be_cart
backend be_cart
    option httpchk GET /healthz
    server s1 127.0.0.1:9511 check
EOF
```
