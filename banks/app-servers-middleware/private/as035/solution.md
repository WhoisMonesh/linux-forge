```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/geo.cfg
frontend fe_geo
    bind *:8535
    default_backend be_geo
backend be_geo
    option httpchk GET /healthz
    server s1 127.0.0.1:9535 check
EOF
```
