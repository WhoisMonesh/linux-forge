```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/assets.cfg
frontend fe_assets
    bind *:8505
    default_backend be_assets
backend be_assets
    option httpchk GET /healthz
    server s1 127.0.0.1:9505 check
EOF
```
