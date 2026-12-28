```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/docs.cfg
frontend fe_docs
    bind *:8521
    default_backend be_docs
backend be_docs
    option httpchk GET /healthz
    server s1 127.0.0.1:9521 check
EOF
```
