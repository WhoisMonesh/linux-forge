```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/analytics.cfg
frontend fe_analytics
    bind *:8503
    default_backend be_analytics
backend be_analytics
    option httpchk GET /healthz
    server s1 127.0.0.1:9503 check
EOF
```
