```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/graphql.cfg
frontend fe_graphql
    bind *:8536
    default_backend be_graphql
backend be_graphql
    option httpchk GET /healthz
    server s1 127.0.0.1:9536 check
EOF
```
