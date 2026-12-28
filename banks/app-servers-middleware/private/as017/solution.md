```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/config.cfg
frontend fe_config
    bind *:8517
    default_backend be_config
backend be_config
    option httpchk GET /healthz
    server s1 127.0.0.1:9517 check
EOF
```
