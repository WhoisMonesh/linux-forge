```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/blog.cfg
frontend fe_blog
    bind *:8509
    default_backend be_blog
backend be_blog
    option httpchk GET /healthz
    server s1 127.0.0.1:9509 check
EOF
```
