```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/grpc.cfg
frontend fe_grpc
    bind *:8537
    default_backend be_grpc
backend be_grpc
    option httpchk GET /healthz
    server s1 127.0.0.1:9537 check
EOF
```
