```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/feed.cfg
frontend fe_feed
    bind *:8527
    default_backend be_feed
backend be_feed
    option httpchk GET /healthz
    server s1 127.0.0.1:9527 check
EOF
```
