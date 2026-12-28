```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/email.cfg
frontend fe_email
    bind *:8523
    default_backend be_email
backend be_email
    option httpchk GET /healthz
    server s1 127.0.0.1:9523 check
EOF
```
