```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/identity.cfg
frontend fe_identity
    bind *:8540
    default_backend be_identity
backend be_identity
    option httpchk GET /healthz
    server s1 127.0.0.1:9540 check
EOF
```
