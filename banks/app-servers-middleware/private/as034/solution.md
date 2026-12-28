```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/gateway.cfg
frontend fe_gateway
    bind *:8534
    default_backend be_gateway
backend be_gateway
    option httpchk GET /healthz
    server s1 127.0.0.1:9534 check
EOF
```
