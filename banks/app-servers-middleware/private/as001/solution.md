```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/accounts.cfg
frontend fe_accounts
    bind *:8501
    default_backend be_accounts
backend be_accounts
    option httpchk GET /healthz
    server s1 127.0.0.1:9501 check
EOF
```
