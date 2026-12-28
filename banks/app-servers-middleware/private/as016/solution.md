```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/cms.cfg
frontend fe_cms
    bind *:8516
    default_backend be_cms
backend be_cms
    option httpchk GET /healthz
    server s1 127.0.0.1:9516 check
EOF
```
