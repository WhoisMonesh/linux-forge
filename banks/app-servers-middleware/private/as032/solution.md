```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/forum.cfg
frontend fe_forum
    bind *:8532
    default_backend be_forum
backend be_forum
    option httpchk GET /healthz
    server s1 127.0.0.1:9532 check
EOF
```
