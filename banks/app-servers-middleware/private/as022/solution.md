```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/downloads.cfg
frontend fe_downloads
    bind *:8522
    default_backend be_downloads
backend be_downloads
    option httpchk GET /healthz
    server s1 127.0.0.1:9522 check
EOF
```
